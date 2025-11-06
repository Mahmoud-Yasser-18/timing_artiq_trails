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


Looks like the llvm ir is compiling the rpc calls but when trying to run the llvm file the rpc is not working.




NOTE 2: 

Looks like all the rpc calls (NDSP) blocks the excution of the kernel untill the rpc method returns. So the corret way to implement an non blocking rpc is to have the NDSP serve do async functions 

"""
class test(EnvExperiment):

    core:Core
    led1:TTLOut

    def build(self):
        self.setattr_device("core")
        self.setattr_device("led1")

    @kernel
    def run(self):
        self.core.reset()
        self.core.break_realtime()
        with parallel:
            self.blink()
            delay(20.0)
        for _ in range(100):
            self.led1.off()
            delay(0.1)
            self.trail()
            self.led1.on()
            delay(0.1)

                    
    @kernel
    def blink(self):
        for _ in range(100):
            self.led1.on()
            delay(0.1)
            self.led1.off()
            delay(0.1)

    @rpc(flags="async")
    def trail(self):
        x= 2+2 



