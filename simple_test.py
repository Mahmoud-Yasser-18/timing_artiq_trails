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
        for _ in range(100):
            self.led1.on()
            delay(0.1)
            self.led1.off()
            delay(0.1)

