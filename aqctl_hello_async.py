#!/usr/bin/env python3
import asyncio
from sipyco.pc_rpc import simple_server_loop

class Hello:
    def __init__(self):
        self.i = 0

    async def _delayed_message(self, msg):
        """Async helper function to handle delay and message printing."""
        await asyncio.sleep(2)
        print(f"message {self.i}: " + msg)
        self.i += 1

    def message(self, msg):
        """Public RPC function that schedules the async message."""
        asyncio.create_task(self._delayed_message(msg))

    def ping(self):
        return True

def main():
        simple_server_loop({"hello": Hello()}, "*", 3249)

if __name__ == "__main__":
    asyncio.run(main())
