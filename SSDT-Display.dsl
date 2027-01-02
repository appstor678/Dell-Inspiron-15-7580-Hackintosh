DefinitionBlock ("", "SSDT", 2, "ACDT", "Display", 0x00000000)
{
    External (_SB_.PCI0.IGPU, DeviceObj)

    Scope (_SB.PCI0.IGPU)
    {
        If (_OSI ("Darwin"))
        {
            Method (_DSM, 4, NotSerialized)  // _DSM: Device-Specific Method
            {
                If ((Arg2 == Zero))
                {
                    Return (Buffer (One)
                    {
                         0x03                                             // .
                    })
                }

                Return (Package (0x16)
                {
                    "device-id",
                    Buffer (0x04)
                    {
                         0x9B, 0x3E, 0x00, 0x00                           // .>..
                    },

                    "AAPL,ig-platform-id",
                    Buffer (0x04)
                    {
                         0x09, 0x00, 0xA5, 0x3E                           // ...>
                    },

                    "framebuffer-patch-enable",
                    Buffer (0x04)
                    {
                         0x01, 0x00, 0x00, 0x00                           // ....
                    },

                    "framebuffer-fbmem",
                    Buffer (0x04)
                    {
                         0x00, 0x90, 0x00, 0x00                           // ....
                    },

                    "framebuffer-stolenmem",
                    Buffer (0x04)
                    {
                         0x00, 0x30, 0x01, 0x00                           // .0..
                    },

                    "framebuffer-con0-enable",
                    Buffer (0x04)
                    {
                         0x01, 0x00, 0x00, 0x00                           // ....
                    },

                    "framebuffer-con0-type",
                    Buffer (0x04)
                    {
                         0x02, 0x00, 0x00, 0x00                           // ....
                    },

                    "framebuffer-con1-enable",
                    Buffer (0x04)
                    {
                         0x01, 0x00, 0x00, 0x00                           // ....
                    },

                    "framebuffer-con1-type",
                    Buffer (0x04)
                    {
                         0x00, 0x00, 0x00, 0x00                           // ....
                    },

                    "framebuffer-con2-enable",
                    Buffer (0x04)
                    {
                         0x01, 0x00, 0x00, 0x00                           // ....
                    },

                    "framebuffer-con2-type",
                    Buffer (0x04)
                    {
                         0x00, 0x00, 0x00, 0x00                           // ....
                    }
                })
            }
        }
    }
}
