@{
    Name        = 'gottfa1_cyclone_iv_v3'
    Title       = "GottFA1 mit dem Cyclone-IV-Board v3 (EP4CE6F17C8, 256-FBGA)"
    BoardId     = '2'
    RtlFamily   = 'cyclone_iv'
    Options     = @()
    BinFolder   = 'GottFA1_CycloneIV_v3'
    ReleasePrefix   = 'GottFA1_v'
    ReleaseArtifact = 'jic'
    Dormant     = $false
    # Keine Soundkarte, kein CH340, kein ESP32 auf dieser Platine.
    VirtualPins = @('audio_o', 'audio_RX', 'SB_Test', 'SB_Dip_Return', 'USB_Rx', 'USB_Tx', 'FA_RXD', 'FA_TXD', 'FA_CTRL_REQ')
    Notes       = 'GottFA1 ohne PLuS; dieselbe Datei laeuft auf GottFA1_PLuS HW 1.x. Im Baum seit 28.12.2026, Vorgaenger V 204. Nicht auf Hardware getestet.'
}
