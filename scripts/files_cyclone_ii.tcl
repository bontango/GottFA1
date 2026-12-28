# Megafunctions fuer die Familie Cyclone II (Quartus 13.0sp1). Ausgewaehlt ueber den
# Schluessel RtlFamily in variants\<name>\variant.psd1.
#
# Gleiche Entity-Namen und Portlisten wie rtl\cyclone_iv\ und rtl\cyclone_10\, aus dem
# frueheren Einzelprojekt GottFA1 uebernommen. SB_RAM/SB_ROM werden hier nicht gebaut
# (HAS_SOUND = false), muessen aber da sein: Quartus loest Entity-Verweise auch im nicht
# genommenen Generate-Zweig auf. Sie sind nach dem Muster von PGOL_ROM angelegt.
set_global_assignment -name QIP_FILE ../../rtl/cyclone_ii/attract.qip
set_global_assignment -name QIP_FILE ../../rtl/cyclone_ii/R5101.qip
set_global_assignment -name QIP_FILE ../../rtl/cyclone_ii/U5_ROM.qip
set_global_assignment -name QIP_FILE ../../rtl/cyclone_ii/U4_ROM.qip
set_global_assignment -name QIP_FILE ../../rtl/cyclone_ii/PGOL_ROM.qip
set_global_assignment -name QIP_FILE ../../rtl/cyclone_ii/SB_RAM.qip
set_global_assignment -name QIP_FILE ../../rtl/cyclone_ii/SB_ROM.qip
