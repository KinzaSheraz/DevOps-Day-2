#!/usr/bin/env python3

from http.server import BaseHTTPRequestHandler, HTTPServer
import os


class HelloHandler(BaseHTTPRequestHandler):

    def do_GET(self):
        message = os.environ.get(
            "APP_MESSAGE",
            "Hello World from Day 2!"
        )

        self.send_response(200)
        self.send_header("Content-Type", "text/plain")
        self.end_headers()

        self.wfile.write(message.encode())

    def log_message(self, format, *args):
        print(f"{self.address_string()} - {format % args}", flush=True)


server = HTTPServer(("127.0.0.1", 8080), HelloHandler)

print("Hello World server running on 127.0.0.1:8080", flush=True)

server.serve_forever()
