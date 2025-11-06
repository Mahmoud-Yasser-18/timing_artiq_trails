from artiq.experiment import *
from artiq.coredevice.core import (
    Core,
    sequential, parallel, delay, delay_mu, at_mu, now_mu,
    host_only, rpc, kernel, subkernel, portable, interleave,
    TNone, TBool, TInt32, TInt64, TFloat, TStr, TBytes, TByteArray, TTuple, TList, TArray, TRange32, TRange64, TVar
)
from artiq.coredevice.ttl import TTLOut
from artiq.coredevice.edge_counter import EdgeCounter
from artiq.coredevice.ad9912 import AD9912
from artiq.coredevice.zotino import Zotino
from artiq.coredevice.urukul import CPLD

from aqctl_hello import Hello

"""



Time after CTRL+C 5 seconds  (86 rpc calls)
Time after the light stopped flashing 18 seconds


Time after CTRL+C 10 seconds  (112 rpc calls)
Time after the light stopped flashing 24 seconds

Time after CTRL+C 15 seconds  (136 rpc calls)
Time after the light stopped flashing 28 seconds


Time after CTRL+C 20 seconds (160 rpc calls)
Time after the light stopped flashing 33 seconds


Time after CTRL+C 30 seconds (212 rpc calls)
Time after the light stopped flashing 43 seconds


Time after CTRL+C 40 seconds (263 rpc calls)
Time after the light stopped flashing 54 seconds

"""
class test(EnvExperiment):

    core:Core
    led1:TTLOut
    hello: Hello

    def build(self):
        self.setattr_device("core")
        self.setattr_device("led1")
        self.setattr_device("hello")

    @kernel
    def run(self):
        self.core.reset()
        self.core.break_realtime()
        self.led1.on()
        delay(0.1)
        self.call_hello()
        self.led1.off()
        delay(0.1)

    @rpc(flags="async")
    def call_hello(self):
        self.hello.message("what?")


