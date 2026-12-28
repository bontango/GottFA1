-- variant_pkg.vhd - was dieses Board ist, als VHDL-Konstante.
-- Variante: hw21x_cyclone_iv_v4 (GottFA1_PLuS HW v2.1x, Cyclone IV v4, EP4CE6E22C8)
--
-- Diese Datei liegt im Variantenordner, nicht in rtl/common/, und ist der ERSTE
-- Eintrag der erzeugten SYS1.qsf. Alles andere im Design ist gemeinsam.
library ieee;
use ieee.std_logic_1164.all;

package variant_pkg is
	-- Ergibt mit SW_SUB aus rtl/common/version_pkg.vhd die Anzeige "V 803 ".
	-- Das ausgelieferte bin/GottFA1_PLuS_HW21x_v801.jic war der Stand 8.01
	-- dieses Boards; die 8 als Board-Kennung bleibt damit erhalten.
	constant BOARD_ID : character := '8';
	-- ESP32-C3 mit FA-Control (rtl/fa_control). Nur das Cyclone-IV-Board v7 traegt
	-- das Modul (X7); alle anderen bauen gen_no_fa_control, FA_RXD/FA_TXD/FA_CTRL_REQ
	-- sind dort VIRTUAL_PIN.
	constant HAS_ESP32 : boolean := false;
	-- Integrated soundcard with DFPlayer, sound DIPs and SB test. All PLuS boards from
	-- HW v2.x have it, the GottFA1 boards do not (and neither PLuS HW 1.x, which runs the
	-- GottFA1 files).
	constant HAS_SOUND : boolean := true;
	-- Start of the game ROMs in the configuration flash (Flash_ROM.vhd), EPCS16.
	constant FLASH_BASE : integer := 16#080000#;
	-- Letter in front of the version on the boot display: 'P' = PLuS, 'V' = GottFA1.
	constant LINE_TAG : character := 'P';
end package variant_pkg;
