"""A stand-in for a shop's Admin API, for checks/local.

python3 server.py PORT. It answers POST /admin/api/2026-10/graphql.json,
which must carry the header X-Shopify-Access-Token: test, or a token of
an app, and serves the results of bulk queries at /files/, which must
not carry it.

POST /admin/oauth/access_token is the client credentials grant, as
Shopify's documentation shows it: a form with grant_type
client_credentials, a client_id and its secret, SECRET-<client_id>, gives
a new token that lasts a day; a wrong secret gives a 400 and
invalid_request, with the description that a real shop gave. The shapes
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
  stagedUploadsCreate   a target at the stand-in's origin, with no path, as
                        Shopify's, with a key and a signature
  bulkOperationRunMutation
                        refused (NO_SUCH_FILE) if nothing was uploaded at
                        the path, or if the mutation mentions nofile;
                        otherwise a productCreate for each line of the
                        file, refused for an empty title, its results in
                        the reverse order

POST / takes the variables of a bulk mutation, as a form whose
fields are the target's parameters, the file last, without the access
token; it answers 201, with XML, as Google's storage does.

  operation revoke_*     the first time, revokes the tokens of the apps
                        given until then, the one sent with it too: a 401

POST /api/2026-10/graphql.json is the Storefront API. A request that
carries the Admin API's token gets a 400. The shop's name says which
token came, the public token public-test or the private one private-test
(another value gets a 401, whose body is assumed), and the buyer's IP
address, if any.

  shop                  a shop
  products              three products, in pages of two; with
                        @inContext(country: $country), the country after
                        each title
  operation sf_throttled_*
                        THROTTLED once, in a 200 with no cost, as
                        Shopify's documentation shows it; then a shop
  operation sf_locked_* a 423 whose errors are a string, as Shopify's
                        documentation shows it

GET /hits/NAME gives how many requests the operation NAME got, and
/hits/grant_CLIENT how many tokens the app CLIENT got.
"""

import email.parser
import email.policy
import json
import sys
import threading
import urllib.parse
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

PORT = int(sys.argv[1])
ENDPOINT = "/admin/api/2026-10/graphql.json"
STOREFRONT = "/api/2026-10/graphql.json"
LOCK = threading.Lock()
HITS = {}
APP_TOKENS = set()
POLLS = {}
UPLOADS = {}
MUTATIONS = {}
PARAMETERS = [("key", "tmp/1/bulk/f00d/bulk_op_vars"), ("Content-Type", "text/jsonl"),
              ("success_action_status", "201"), ("acl", "private"), ("policy", "cG9saWN5"),
              ("x-goog-signature", "abc")]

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
    if "stagedUploadsCreate" in query:
        target = {"url": "http://127.0.0.1:%d" % PORT, "resourceUrl": None,
                  "parameters": [{"name": n, "value": v} for n, v in PARAMETERS]}
        return {"data": {"stagedUploadsCreate": {"stagedTargets": [target], "userErrors": []}}}
    if "bulkOperationRunMutation" in query:
        path = variables.get("stagedUploadPath")
        mutation = variables.get("mutation", "")
        with LOCK:
            data = UPLOADS.get(path)
        if data is None or "nofile" in mutation:
            return {"data": {"bulkOperationRunMutation": {"bulkOperation": None, "userErrors": [
                {"field": None, "message": "The JSONL file could not be found.", "code": "NO_SUCH_FILE"}]}}}
        results = []
        for i, line in enumerate(data.decode().splitlines()):
            title = json.loads(line)["product"]["title"]
            if title:
                r = {"productCreate": {"product": {"id": "gid://shopify/Product/%d" % (100 + i), "title": title},
                                       "userErrors": []}}
            else:
                r = {"productCreate": {"product": None,
                                       "userErrors": [{"field": ["title"], "message": "Title can't be blank"}]}}
            results.append({"data": r, "__lineNumber": i})
        with LOCK:
            n = 10 + len(MUTATIONS)
            MUTATIONS[n] = "".join(json.dumps(r) + "\n" for r in reversed(results))
        return {"data": {"bulkOperationRunMutation": {"bulkOperation": operation(n, "CREATED"), "userErrors": []}}}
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
        elif n in MUTATIONS:
            op = operation(n, "COMPLETED", url="http://127.0.0.1:%d/files/bulk-%d.jsonl?signature=abc" % (PORT, n))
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
        if self.path == "/":
            return self.upload(raw)
        body = json.loads(raw or b"{}")
        if self.path == STOREFRONT:
            return self.storefront(body)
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

    def storefront(self, body):
        if self.headers.get("X-Shopify-Access-Token") is not None:
            return self.send(400, {"errors": "the Admin API's token was sent to the Storefront API"})
        public = self.headers.get("X-Shopify-Storefront-Access-Token")
        private = self.headers.get("Shopify-Storefront-Private-Token")
        if public not in (None, "public-test") or private not in (None, "private-test"):
            return self.send(401, {"errors": "Invalid Storefront access token"})
        name = body.get("operationName") or ""
        with LOCK:
            hits = HITS[name] = HITS.get(name, 0) + 1
        if name.startswith("sf_throttled") and hits == 1:
            return self.send(200, {"errors": [{"message": "Throttled", "extensions": {"code": "THROTTLED"}}]})
        if name.startswith("sf_locked"):
            return self.send(423, {"errors": "This shop is unavailable"})
        query = body.get("query", "")
        variables = body.get("variables") or {}
        if "products(" in query:
            start = int(variables.get("after") or 0)
            first = int(variables.get("first", 50))
            page = PRODUCTS[start:start + first]
            end = start + len(page)
            # @inContext(country: $country): the titles say which country.
            where = " (%s)" % variables["country"] if "@inContext" in query and "country" in variables else ""
            return self.send(200, {"data": {"products": {"nodes": [{"title": t + where} for t in page],
                                   "pageInfo": {"hasNextPage": end < len(PRODUCTS), "endCursor": str(end)}}}})
        if "shop" in query:
            who = "private token" if private else "public token" if public else "no token"
            ip = self.headers.get("Shopify-Storefront-Buyer-IP")
            return self.send(200, {"data": {"shop": {"name": "Test storefront, %s%s" % (
                who, ", buyer " + ip if ip else "")}}})
        return self.send(200, {"errors": [{"message": "the stand-in does not know this query: " + query}]})

    def upload(self, raw):
        if self.headers.get("X-Shopify-Access-Token") is not None:
            return self.send(400, "the access token was sent to the storage", "text/plain")
        message = email.parser.BytesParser(policy=email.policy.HTTP).parsebytes(
            b"Content-Type: " + self.headers.get("Content-Type", "").encode() + b"\r\n\r\n" + raw)
        parts = [(p.get_param("name", header="content-disposition"), p.get_payload(decode=True))
                 for p in message.iter_parts()]
        names = [n for n, _ in parts]
        if names != [n for n, _ in PARAMETERS] + ["file"]:
            return self.send(400, "<Error><Message>fields: %s</Message></Error>" % names, "application/xml")
        fields = dict(parts)
        if any(fields[n].decode() != v for n, v in PARAMETERS):
            return self.send(403, "<Error><Code>SignatureDoesNotMatch</Code></Error>", "application/xml")
        with LOCK:
            UPLOADS[fields["key"].decode()] = fields["file"]
        self.send(201, "<PostResponse><Key>%s</Key></PostResponse>" % fields["key"].decode(), "application/xml")

    def grant(self, form):
        one = lambda k: (form.get(k) or [None])[0]
        client = one("client_id")
        if one("grant_type") != "client_credentials":
            return self.send(400, {"error": "unsupported_grant_type"})
        if client is None or one("client_secret") != "SECRET-" + client:
            return self.send(400, {"error": "invalid_request", "error_description": "Missing or invalid client secret"})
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
            if self.path == "/files/bulk-1.jsonl?signature=abc":
                return self.send(200, RESULTS, "application/jsonl")
            for n, results in list(MUTATIONS.items()):
                if self.path == "/files/bulk-%d.jsonl?signature=abc" % n:
                    return self.send(200, results, "application/jsonl")
            return self.send(403, "bad signature", "text/plain")
        self.send(404, "not found", "text/plain")

    def log_message(self, *args):
        pass


ThreadingHTTPServer(("127.0.0.1", PORT), Handler).serve_forever()
