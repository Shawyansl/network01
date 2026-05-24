import http.server
import socketserver
import os

PORT = 8080

try:
    if not os.path.exists("index.html"):
        with open("index.html", "w", encoding="utf-8") as f:
            f.write("<html><body><h1>Hello from Python HTTP Server!</h1></body></html>")
        print("index.html created successfully.")
except Exception as e:
    print(f"Warning: Could not create index.html. Error: {e}")

Handler = http.server.SimpleHTTPRequestHandler

with socketserver.TCPServer(("", PORT), Handler) as httpd:
    print(f"Server is running at http://localhost:{PORT}")
    try:
        httpd.serve_forever()
    except KeyboardInterrupt:
        print("\nServer stopped.")
        httpd.shutdown()
