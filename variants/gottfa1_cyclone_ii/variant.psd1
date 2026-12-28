@{
    Name        = 'gottfa1_cyclone_ii'
    Title       = "GottFA1 mit dem Cyclone-II-Board (EP2C5T144C8)"
    BoardId     = '1'
    RtlFamily   = 'cyclone_ii'
    Options     = @()
    BinFolder   = 'GottFA1_CycloneII'
    ReleasePrefix   = 'GottFA1_v'
    ReleaseArtifact = 'pof'
    Dormant     = $false
    # Quartus 13.0sp1 ignoriert VIRTUAL_PIN - deshalb die Huelle, die nur die echten
    # Ports deklariert und das EPCS4 ueber den ASMI-Block anschliesst.
    TopEntity   = 'SYS1_cii'
    # EPCS4 (512 KB) statt EPCS16: ROMs ab 040000h, passt zu FLASH_BASE in variant_pkg.vhd.
    FlashBase   = 0x040000
    # Die .pof (AS-Stecker) ist wie bisher das Hauptartefakt, die .jic (JTAG) geht mit.
    ExtraArtifacts = @('jic')
    VirtualPins = @()
    Notes       = 'GottFA1 ohne PLuS; dieselbe Datei laeuft auf GottFA1_PLuS HW 1.x. Im Baum seit 28.12.2026, Vorgaenger V 100. Nicht auf Hardware getestet.'
}
