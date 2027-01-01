// A processor-level _LPI entry must be a register, not a parent-state value.
// Use Arm FFH WFI until PSCI core power-down and resume are validated.
Device (SYSM)
{
    Name (_HID, "ACPI0010")
    Name (_UID, Zero)

    Device (CL00)
    {
        Name (_HID, "ACPI0010")
        Name (_UID, 0x10)

        Device (CPU0)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, Zero)
            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }
            Name (_LPI, Package ()
            {
                Zero, Zero, One,
                Package ()
                {
                    Zero, Zero, One, Zero, Zero, Zero,
                    ResourceTemplate () { Register (FFixedHW, 0x20, 0, 0xFFFFFFFF, 3) },
                    ResourceTemplate () { Register (SystemMemory, 0, 0, 0, 0) },
                    ResourceTemplate () { Register (SystemMemory, 0, 0, 0, 0) },
                    "UWS6152.A55.WFI"
                }
            })
        }

        Device (CPU1)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, One)
            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }
            Name (_LPI, Package ()
            {
                Zero, Zero, One,
                Package ()
                {
                    Zero, Zero, One, Zero, Zero, Zero,
                    ResourceTemplate () { Register (FFixedHW, 0x20, 0, 0xFFFFFFFF, 3) },
                    ResourceTemplate () { Register (SystemMemory, 0, 0, 0, 0) },
                    ResourceTemplate () { Register (SystemMemory, 0, 0, 0, 0) },
                    "UWS6152.A55.WFI"
                }
            })
        }

        Device (CPU2)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 0x02)
            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }
            Name (_LPI, Package ()
            {
                Zero, Zero, One,
                Package ()
                {
                    Zero, Zero, One, Zero, Zero, Zero,
                    ResourceTemplate () { Register (FFixedHW, 0x20, 0, 0xFFFFFFFF, 3) },
                    ResourceTemplate () { Register (SystemMemory, 0, 0, 0, 0) },
                    ResourceTemplate () { Register (SystemMemory, 0, 0, 0, 0) },
                    "UWS6152.A55.WFI"
                }
            })
        }
    }

    Device (CL01)
    {
        Name (_HID, "ACPI0010")
        Name (_UID, 0x20)

        Device (CPU3)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 0x03)
            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }
            Name (_LPI, Package ()
            {
                Zero, Zero, One,
                Package ()
                {
                    Zero, Zero, One, Zero, Zero, Zero,
                    ResourceTemplate () { Register (FFixedHW, 0x20, 0, 0xFFFFFFFF, 3) },
                    ResourceTemplate () { Register (SystemMemory, 0, 0, 0, 0) },
                    ResourceTemplate () { Register (SystemMemory, 0, 0, 0, 0) },
                    "UWS6152.A75.WFI"
                }
            })
        }
    }
}
