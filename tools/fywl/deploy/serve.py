#!/usr/bin/env python3
# SPDX-License-Identifier: AGPL-3.0-or-later
# cozyclay-fywl: serves a built Studio (dist/) on the LAN. Standard library only.
#   serve.py <site-dir> [port]   -> http://<host>:<port>/app/
import functools, http.server, mimetypes, sys

mimetypes.add_type("application/wasm", ".wasm")
mimetypes.add_type("text/javascript", ".mjs")
mimetypes.add_type("model/gltf-binary", ".glb")

class Handler(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        # HTML is re-checked every load so a new deploy shows up; hashed assets can be cached.
        path = self.path.split("?", 1)[0]
        if path.endswith("/") or path.endswith(".html"):
            self.send_header("Cache-Control", "no-cache")
        elif path.startswith("/assets/"):
            self.send_header("Cache-Control", "public, max-age=31536000, immutable")
        super().end_headers()

    def log_message(self, fmt, *args):
        pass

if __name__ == "__main__":
    root = sys.argv[1]
    port = int(sys.argv[2]) if len(sys.argv) > 2 else 8090
    server = http.server.ThreadingHTTPServer(("0.0.0.0", port), functools.partial(Handler, directory=root))
    print(f"cozyclay-fywl serving {root} on :{port}", flush=True)
    server.serve_forever()
