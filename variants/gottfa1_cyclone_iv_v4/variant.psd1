@{
    Name        = 'gottfa1_cyclone_iv_v4'
    Title       = "GottFA1 mit dem Cyclone-IV-Board v4 (EP4CE6E22C8, 144-EQFP)"
    BoardId     = '3'
    RtlFamily   = 'cyclone_iv'
    Options     = @()
    BinFolder   = 'GottFA1_CycloneIV_v4'
    ReleasePrefix   = 'GottFA1_v'
    ReleaseArtifact = 'jic'
    Dormant     = $false
    # Keine Soundkarte, kein CH340, kein ESP32 auf dieser Platine.
    VirtualPins = @('audio_o', 'audio_RX', 'SB_Test', 'SB_Dip_Return', 'USB_Rx', 'USB_Tx', 'FA_RXD', 'FA_TXD', 'FA_CTRL_REQ')
    Notes       = 'GottFA1 ohne PLuS; dieselbe Datei laeuft auf GottFA1_PLuS HW 1.x. Im Baum seit 28.12.2026, Vorgaenger V 304. Nicht auf Hardware getestet.'
}
