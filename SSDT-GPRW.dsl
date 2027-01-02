DefinitionBlock ("", "SSDT", 2, "DRTNIA", "GPRW", 0x00000000)
{
    External (_SB_.PCI0.XPRW, MethodObj)    // 2 Arguments

    Method (GPRW, 2, NotSerialized)
    {
        If (_OSI ("Darwin"))
        {
            If ((Arg0 == 0x6D))
            {
                Return (Package (0x02)
                {
                    0x6D,
                    Zero
                })
            }

            If ((Arg0 == 0x0D))
            {
                Return (Package (0x02)
                {
                    0x0D,
                    Zero
                })
            }

            If ((Arg0 == 0x69))
            {
                Return (Package (0x02)
                {
                    0x69,
                    0x03
                })
            }
        }

        Return (\_SB.PCI0.XPRW (Arg0, Arg1))
    }
}
