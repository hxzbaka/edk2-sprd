// Y60 uses a minimal namespace. Do not import other boards' idle states.
DefinitionBlock ("DSDT.aml", "DSDT", 2, "SPRD", "Y60", 0x00010001)
{
    Scope (\_SB)
    {
        Device (URT0)
        {
            Name (_HID, "SPRD0001")
            Name (_UID, Zero)
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x20210000, 0x00001000)
            })
        }

        // These are MADT GICC processor UIDs, not MPIDR affinity values.
        Device (CPU0) { Name (_HID, "ACPI0007") Name (_UID, Zero) }
        Device (CPU1) { Name (_HID, "ACPI0007") Name (_UID, One) }
        Device (CPU2) { Name (_HID, "ACPI0007") Name (_UID, 2) }
        Device (CPU3) { Name (_HID, "ACPI0007") Name (_UID, 3) }
        Device (CPU4) { Name (_HID, "ACPI0007") Name (_UID, 4) }
        Device (CPU5) { Name (_HID, "ACPI0007") Name (_UID, 5) }
        Device (CPU6) { Name (_HID, "ACPI0007") Name (_UID, 6) }
        Device (CPU7) { Name (_HID, "ACPI0007") Name (_UID, 7) }
    }
}
