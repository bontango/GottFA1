@{
    Name        = 'gottfa1_cyclone_10'
    Title       = "GottFA1 mit dem Cyclone-10-Board (10CL006YE144C8G)"
    BoardId     = '4'
    RtlFamily   = 'cyclone_10'
    Options     = @()
    BinFolder   = 'GottFA1_Cyclone10'
    ReleasePrefix   = 'GottFA1_v'
    ReleaseArtifact = 'jic'
    Dormant     = $false
    # Keine Soundkarte, kein CH340, kein ESP32 auf dieser Platine.
    VirtualPins = @('audio_o', 'audio_RX', 'SB_Test', 'SB_Dip_Return', 'USB_Rx', 'USB_Tx', 'FA_RXD', 'FA_TXD', 'FA_CTRL_REQ')
    Notes       = 'GottFA1 ohne PLuS; dieselbe Datei laeuft auf GottFA1_PLuS HW 1.x. Im Baum seit 28.12.2026, Vorgaenger V 404. Nicht auf Hardware getestet.'
}
