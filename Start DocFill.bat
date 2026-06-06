@echo off & (for %%P in (py python python3) do @where %%P >nul 2>nul && (%%P -x "%~f0" %* & exit /b)) & echo( & echo   Python 3 was not found on this PC. & echo   Install it (free) from https://www.python.org/downloads/ & echo   During setup, tick "Add Python to PATH", then double-click this file again. & echo( & pause & exit /b 1
# ----------------------------------------------------------------------------
#  P6DCS launcher  (the line above is Windows batch; everything below is Python)
#  Double-click this file: it starts a tiny local web server in THIS folder and
#  opens P6DCS in your browser. Keep the window open while you work.
# ----------------------------------------------------------------------------
import os, sys, socket, threading, webbrowser
from http.server import SimpleHTTPRequestHandler
from socketserver import ThreadingTCPServer

ROOT = os.path.dirname(os.path.abspath(__file__))
os.chdir(ROOT)

def pick_port(preferred=8000):
    """Use 8000 if free, otherwise let the OS hand us any open port."""
    for candidate in (preferred, 0):
        s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        try:
            s.bind(("127.0.0.1", candidate))
            port = s.getsockname()[1]
            s.close()
            return port
        except OSError:
            s.close()
    return preferred

class Server(ThreadingTCPServer):
    allow_reuse_address = True
    daemon_threads = True

class QuietHandler(SimpleHTTPRequestHandler):
    def log_message(self, *args):   # keep the window tidy
        pass

def main():
    if not os.path.exists(os.path.join(ROOT, "index.html")):
        print("  Could not find index.html next to this launcher.")
        print("  Put 'Start P6DCS.bat', 'index.html' and the 'P6DCS' folder together.")
        input("\n  Press Enter to close...")
        return

    port = pick_port(8000)
    url = "http://localhost:%d/" % port

    try:
        httpd = Server(("127.0.0.1", port), QuietHandler)
    except OSError as e:
        print("  Could not start the server:", e)
        input("\n  Press Enter to close...")
        return

    threading.Timer(0.7, lambda: webbrowser.open(url)).start()

    bar = "=" * 54
    print(bar)
    print("   By Param Suthar")
    print("   P6DCS is running")
    print("   " + url)
    print(bar)
    print("   Your browser should open automatically.")
    print("   Keep THIS window open while you work.")
    print("   Close this window (or press Ctrl+C) to stop the server.")
    print(bar)

    try:
        httpd.serve_forever()
    except KeyboardInterrupt:
        print("\n   Stopping...")
    finally:
        httpd.server_close()

main()
