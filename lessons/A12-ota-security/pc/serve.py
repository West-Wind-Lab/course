"""A small web server for the updates (lesson A12): one folder, https if
it gets a certificate, and it can go on in the middle of a file.

    serve.py FOLDER PORT [CERTIFICATE KEY]
"""
import http.server
import re
import ssl
import sys
import time
from pathlib import Path

folder, port, *tls = sys.argv[1:]


class Handler(http.server.BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def do_GET(self):
        path = Path(folder) / Path(self.path).name
        if not path.is_file():
            self.send_error(404)
            return
        data, first = path.read_bytes(), 0
        asked = re.fullmatch(r"bytes=(\d+)-", self.headers.get("Range", ""))
        if asked and int(asked.group(1)) < len(data):
            first = int(asked.group(1))
        print(f"{self.path} from byte {first}", flush=True)
        self.send_response(206 if first else 200)
        if first:
            self.send_header("Content-Range", f"bytes {first}-{len(data) - 1}/{len(data)}")
        self.send_header("Content-Length", str(len(data) - first))
        self.end_headers()
        try:
            for i in range(first, len(data), 4096):
                self.wfile.write(data[i:i + 4096])
                time.sleep(0.05)  # as slow as a weak radio link
        except OSError:
            pass  # the station is gone

    def log_message(self, *args):
        pass


server = http.server.ThreadingHTTPServer(("", int(port)), Handler)
if tls:
    context = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
    context.load_cert_chain(*tls)
    server.socket = context.wrap_socket(server.socket, server_side=True)
server.serve_forever()
