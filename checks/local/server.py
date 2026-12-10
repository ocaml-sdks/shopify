"""A stand-in for a shop's Admin API, for checks/local.

python3 server.py PORT. It answers POST /admin/api/2026-10/graphql.json,
which must carry the header X-Shopify-Access-Token: test, or a token of
an app, and serves the results of bulk queries at /files/, which must
not carry it.

POST /admin/oauth/access_token is the client credentials grant, as
Shopify's documentation shows it: a form with grant_type
client_credentials, a client_id and its secret, SECRET-<client_id>, gives
a new token that lasts a day; a wrong secret gives a 400 and
invalid_client (the error's body is assumed). The shapes
of the answers follow Shopify's documentation where it shows them (a
successful answer and its cost, MAX_COST_EXCEEDED, the start and the
results of a bulk query, an error as a string). Those it does not show
are assumed: a throttled answer, here a 200 with no data and its cost,
and the body of a 401. None has been compared with a real shop's.

  shop                  a shop
  productsCount         3
  products              three products, in pages of two
  operation throttled   THROTTLED once, with a cost that a bucket
                        refilled at 100 points a second holds again
                        after 0.4 s; then a shop
  operation too_costly  MAX_COST_EXCEEDED, every time
  bulkOperationRunQuery a query that mentions orders fails, one that
                        mentions nothing gives no results, one that
                        mentions invalid is refused; any other gives
                        products and their variants
  bulkOperation(id)     RUNNING, then the outcome

  operation revoke_*     the first time, revokes the tokens of the apps
                        given until then, the one sent with it too: a 401

GET /hits/NAME gives how many requests the operation NAME got, and
/hits/grant_CLIENT how many tokens the app CLIENT got.
"""

import json
import sys
import threading
import urllib.parse
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

PORT = int(sys.argv[1])
ENDPOINT = "/admin/api/2026-10/graphql.json"
LOCK = threading.Lock()
HITS = {}
APP_TOKENS = set()
POLLS = {}

PRODUCTS = ["Red shirt", "Blue shirt", "Green hat"]

RESULTS = "\n".join(json.dumps(o) for o in [
    {"id": "gid://shopify/Product/1", "title": "Red shirt"},
    {"id": "gid://shopify/ProductVariant/11", "title": "S", "__parentId": "gid://shopify/Product/1"},
    {"id": "gid://shopify/ProductVariant/12", "title": "M", "__parentId": "gid://shopify/Product/1"},
    {"id": "gid://shopify/Product/2", "title": "Blue shirt"},
    {"id": "gid://shopify/ProductVariant/21", "title": "L", "__parentId": "gid://shopify/Product/2"},
]) + "\n"


def cost(requested, available):
    return {"cost": {"requestedQueryCost": requested, "actualQueryCost": None,
                     "throttleStatus": {"maximumAvailable": 2000.0, "currentlyAvailable": available,
                                        "restoreRate": 100.0}}}


def operation(n, status, url=None, error=None):
    return {"id": "gid://shopify/BulkOperation/%d" % n, "status": status, "errorCode": error,
            "objectCount": "5" if status == "COMPLETED" and url else "0", "url": url, "partialDataUrl": None,
            "type": "QUERY", "query": "", "createdAt": "2026-12-10T10:00:00Z", "completedAt": None,
            "fileSize": None, "rootObjectCount": "0"}


def answer(body):
    query = body.get("query", "")
    variables = body.get("variables") or {}
    name = body.get("operationName")
    with LOCK:
        hits = HITS[name] = HITS.get(name, 0) + 1
    name = name or ""
    if name.startswith("throttled") and hits == 1:
        return {"errors": [{"message": "Throttled", "extensions": {"code": "THROTTLED",
                "documentation": "https://shopify.dev/api/usage/rate-limits"}}], "extensions": cost(50, 10)}
    if name.startswith("too_costly"):
        return {"errors": [{"message": "Query cost is 2003, which exceeds the single query max cost limit (1000).",
                            "extensions": {"code": "MAX_COST_EXCEEDED", "cost": 2003, "maxCost": 1000}}],
                "extensions": cost(2003, 2000)}
    if "bulkOperationRunQuery" in query:
        q = variables.get("query", "")
        if "invalid" in q:
            return {"data": {"bulkOperationRunQuery": {"bulkOperation": None, "userErrors": [
                {"field": ["query"], "message": "Invalid bulk query: Field 'invalid' doesn't exist"}]}}}
        n = 2 if "orders" in q else 3 if "nothing" in q else 1
        return {"data": {"bulkOperationRunQuery": {"bulkOperation": operation(n, "CREATED"), "userErrors": []}}}
    if "bulkOperation(" in query:
        n = int(variables.get("id", "/0").rsplit("/", 1)[1])
        with LOCK:
            polls = POLLS[n] = POLLS.get(n, 0) + 1
        if polls == 1:
            op = operation(n, "RUNNING")
        elif n == 1:
            op = operation(n, "COMPLETED", url="http://127.0.0.1:%d/files/bulk-1.jsonl?signature=abc" % PORT)
        elif n == 2:
            op = operation(n, "FAILED", error="INTERNAL_SERVER_ERROR")
        else:
            op = operation(n, "COMPLETED")
        return {"data": {"bulkOperation": op}}
    if "productsCount" in query:
        return {"data": {"productsCount": {"count": len(PRODUCTS), "precision": "EXACT"}}, "extensions": cost(1, 1999)}
    if "products(" in query:
        start = int(variables.get("after") or 0)
        first = int(variables.get("first", 50))
        page = PRODUCTS[start:start + first]
        end = start + len(page)
        return {"data": {"products": {"nodes": [{"title": t} for t in page],
                                      "pageInfo": {"hasNextPage": end < len(PRODUCTS), "endCursor": str(end)}}}}
    if "shop" in query:
        return {"data": {"shop": {"name": "Test shop", "currencyCode": "EUR"}}, "extensions": cost(1, 1999)}
    return {"errors": [{"message": "the stand-in does not know this query: " + query}]}


class Handler(BaseHTTPRequestHandler):
    def send(self, status, body, content_type="application/json"):
        data = body.encode() if isinstance(body, str) else json.dumps(body).encode()
        self.send_response(status)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_POST(self):
        length = int(self.headers.get("Content-Length", 0))
        raw = self.rfile.read(length)
        if self.path == "/admin/oauth/access_token":
            return self.grant(urllib.parse.parse_qs(raw.decode()))
        body = json.loads(raw or b"{}")
        if self.path != ENDPOINT:
            return self.send(404, {"errors": "Not Found: " + self.path})
        name = str(body.get("operationName"))
        if name.startswith("revoke") and HITS.get(name, 0) == 0:
            HITS[name] = 1
            APP_TOKENS.clear()
        token = self.headers.get("X-Shopify-Access-Token")
        if token != "test" and token not in APP_TOKENS:
            return self.send(401, {"errors": "[API] Invalid API key or access token (unrecognized login or wrong password)"})
        self.send(200, answer(body))

    def grant(self, form):
        one = lambda k: (form.get(k) or [None])[0]
        client = one("client_id")
        if one("grant_type") != "client_credentials":
            return self.send(400, {"error": "unsupported_grant_type"})
        if client is None or one("client_secret") != "SECRET-" + client:
            return self.send(400, {"error": "invalid_client", "error_description": "Client authentication failed."})
        n = HITS["grant_" + client] = HITS.get("grant_" + client, 0) + 1
        token = "%s-%d" % (client, n)
        APP_TOKENS.add(token)
        self.send(200, {"access_token": token, "scope": "read_products", "expires_in": 86399})

    def do_GET(self):
        if self.path.startswith("/hits/"):
            return self.send(200, str(HITS.get(self.path[len("/hits/"):], 0)), "text/plain")
        if self.path.startswith("/files/"):
            if self.headers.get("X-Shopify-Access-Token") is not None:
                return self.send(400, "the access token was sent to the storage", "text/plain")
            if self.path != "/files/bulk-1.jsonl?signature=abc":
                return self.send(403, "bad signature", "text/plain")
            return self.send(200, RESULTS, "application/jsonl")
        self.send(404, "not found", "text/plain")

    def log_message(self, *args):
        pass


ThreadingHTTPServer(("127.0.0.1", PORT), Handler).serve_forever()
