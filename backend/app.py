from http.server import HTTPServer, BaseHTTPRequestHandler

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header('Content-type', 'text/plain; charset=utf-8')
        self.end_headers()
        self.wfile.write(b"Hello from Effective Mobile!")

# Запускаем сервер сразу, так как в Dockerfile используется CMD ["python", "app.py"]
server = HTTPServer(('0.0.0.0', 8080), Handler)
print("Server started on port 8080")
server.serve_forever()