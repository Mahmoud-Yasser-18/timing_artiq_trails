#!/usr/bin/env python3

from sipyco.pc_rpc import simple_server_loop
import time
class Hello:

    def __init__(self):
        self.i=0
    def message(self, msg):
        print(f"message {self.i}: " + msg)

        self.i+=1
        time.sleep(2)

    def ping(self):
        return True

def main():
    simple_server_loop({"hello": Hello()}, "*", 3249)

if __name__ == "__main__":
    main()
