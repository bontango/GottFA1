-- variant_pkg.vhd - was dieses Board ist, als VHDL-Konstante.
-- Variante: gottfa1_cyclone_iv_v3 (GottFA1 mit dem Cyclone-IV-Board v3 (EP4CE6F17C8, 256-FBGA))
--
-- Dieselbe Datei laeuft auf GottFA1 und auf GottFA1_PLuS HW 1.x.
-- Diese Datei liegt im Variantenordner, nicht in rtl/common/, und ist der ERSTE
-- Eintrag der erzeugten SYS1.qsf. Alles andere im Design ist gemeinsam.
library ieee;
use ieee.std_logic_1164.all;

package variant_pkg is
	-- Ergibt mit LINE_TAG und SW_SUB (rtl/common/version_pkg.vhd) die Anzeige "V 231 ".
	-- Historische Nummer dieses Boards (zuletzt V 204).
	constant BOARD_ID : character := '2';
	-- ESP32-C3 mit FA-Control (rtl/fa_control): hier nicht.
	constant HAS_ESP32 : boolean := false;
	-- Integrated soundcard with DFPlayer, sound DIPs and SB test: not on GottFA1 and not
	-- on GottFA1_PLuS HW 1.x.
	constant HAS_SOUND : boolean := false;
	-- Start of the game ROMs in the configuration flash (Flash_ROM.vhd).
	-- EPCS16.
	constant FLASH_BASE : integer := 16#080000#;
	-- Letter in front of the version on the boot display: 'P' = PLuS, 'V' = GottFA1.
	constant LINE_TAG : character := 'V';
end package variant_pkg;
