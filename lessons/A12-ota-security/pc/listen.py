"""The listener of lesson A12: a computer between the station and its
server. It passes everything on, and writes down what the station says.

    listen.py PORT SERVER_PORT FILE
"""
import socket
import sys
import threading

port, server_port, name = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
heard = open(name, "wb")


def pass_on(source, target, write_down):
    try:
        while data := source.recv(65536):
            if write_down:
                heard.write(data)
                heard.flush()
            target.sendall(data)
        target.shutdown(socket.SHUT_WR)
    except OSError:
        pass  # one of them is gone


with socket.create_server(("127.0.0.1", port)) as door:
    while True:
        station, _ = door.accept()
        server = socket.create_connection(("127.0.0.1", server_port))
        threading.Thread(target=pass_on, args=(station, server, True), daemon=True).start()
        threading.Thread(target=pass_on, args=(server, station, False), daemon=True).start()
