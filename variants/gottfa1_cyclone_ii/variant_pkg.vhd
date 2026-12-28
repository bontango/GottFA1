-- variant_pkg.vhd - was dieses Board ist, als VHDL-Konstante.
-- Variante: gottfa1_cyclone_ii (GottFA1 mit dem Cyclone-II-Board (EP2C5T144C8))
--
-- Dieselbe Datei laeuft auf GottFA1 und auf GottFA1_PLuS HW 1.x.
-- Diese Datei liegt im Variantenordner, nicht in rtl/common/, und ist der ERSTE
-- Eintrag der erzeugten SYS1.qsf. Alles andere im Design ist gemeinsam.
library ieee;
use ieee.std_logic_1164.all;

package variant_pkg is
	-- Ergibt mit LINE_TAG und SW_SUB (rtl/common/version_pkg.vhd) die Anzeige "V 131 ".
	-- Historische Nummer dieses Boards (zuletzt V 100).
	constant BOARD_ID : character := '1';
	-- ESP32-C3 mit FA-Control (rtl/fa_control): hier nicht.
	constant HAS_ESP32 : boolean := false;
	-- Integrated soundcard with DFPlayer, sound DIPs and SB test: not on GottFA1 and not
	-- on GottFA1_PLuS HW 1.x.
	constant HAS_SOUND : boolean := false;
	-- Start of the game ROMs in the configuration flash (Flash_ROM.vhd).
	-- EPCS4, 512 KByte: 16 games of 16 KByte from 040000h fill it exactly to the end,
	-- the uncompressed EP2C5 bitstream ends below 028000h.
	constant FLASH_BASE : integer := 16#040000#;
	-- Letter in front of the version on the boot display: 'P' = PLuS, 'V' = GottFA1.
	constant LINE_TAG : character := 'V';
end package variant_pkg;
