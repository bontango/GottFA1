-- SYS1_cii - board shell for the Cyclone II variant (gottfa1_cyclone_ii)
-- (c)2026 bontango
--
-- This is free software: you can redistribute
-- it and/or modify it under the terms of the GNU General
-- Public License as published by the Free Software
-- Foundation, either version 3 of the License, or (at your
-- option) any later version.
--
-- This is distributed in the hope that it will
-- be useful, but WITHOUT ANY WARRANTY; without even the
-- implied warranty of MERCHANTABILITY or FITNESS FOR A
-- PARTICULAR PURPOSE. See the GNU General Public License
-- for more details.
--
-- Same idea as top/WillFA7_cii.vhd in github.com/bontango/WillFA7:
--
-- 1. Quartus II 13.0sp1 Web Edition accepts VIRTUAL_PIN and then ignores it. The ports
--    of top/SYS1.vhd this board does not have would be placed on real pins and driven.
--    So this shell declares only the ports that exist.
-- 2. On Cyclone II DCLK and DATA0 are dedicated configuration pins without user I/O.
--    The configuration flash (EPCS4) is reached through the ASMI block instead, the
--    hard macro that Altera's own EPCS controller uses.
--
-- The file is in EVERY variant's file list, so a port added to SYS1 and forgotten here
-- shows up in every build. It is only elaborated where it is the top level (TopEntity
-- in variant.psd1).
--
-- The extra level of hierarchy renames the nodes below it: variants/gottfa1_cyclone_ii/
-- SYS1.sdc addresses the CPU clock as 'SYS1:CORE|cpu_clk_gen:clock_gen|cpu_clk_out'.
-- Do not rename the label CORE without changing that file. VHDL-93 only.
library ieee;
use ieee.std_logic_1164.all;

entity SYS1_cii is
	port(
		clk_50 : in std_logic;
		reset_sw : in std_logic;
		LED_0 : out std_logic;
		LED_1 : out std_logic;
		LED_2 : out std_logic;
		LED_SD_Error : out std_logic;
		LED_active : out std_logic;
		LED_Test : out std_logic;
		sw_strobe : buffer std_logic_vector(4 downto 0);
		sw_return : in std_logic_vector(7 downto 0);
		GTB_dips : in std_logic_vector(7 downto 0);
		sw1_dips : in std_logic_vector(3 downto 0);
		sw2_dips : in std_logic_vector(3 downto 0);
		sw_reset : in std_logic;
		sw_outhole : in std_logic;
		sw_slam : in std_logic;
		ld : out std_logic_vector(3 downto 0);
		ds : out std_logic_vector(3 downto 0);
		disp_strobes : buffer std_logic_vector(3 downto 0);
		disp_seg_A : out std_logic_vector(1 to 8);
		disp_seg_B : out std_logic_vector(1 to 8);
		solenoids : out std_logic_vector(7 downto 0);
		CS_SDcard : buffer std_logic;
		CS_EEprom : buffer std_logic;
		MOSI : out std_logic;
		MISO : in std_logic;
		CLK : out std_logic;
		Button_Test : in std_logic
		);
end SYS1_cii;

architecture rtl of SYS1_cii is
	-- Declared here instead of 'library cycloneii': Quartus 22.1 has no such library.
	-- oe is active low: '0' = the block drives the configuration pins.
	component cycloneii_asmiblock
		port(
			data0out : out std_logic;
			dclkin   : in std_logic;
			oe       : in std_logic;
			scein    : in std_logic;
			sdoin    : in std_logic
		);
	end component;

	signal flash_dclk  : std_logic;
	signal flash_ncs   : std_logic;
	signal flash_asdo  : std_logic;
	signal flash_data0 : std_logic;
begin

ASMI: cycloneii_asmiblock
port map(
	data0out => flash_data0,
	dclkin   => flash_dclk,
	oe       => '0',
	scein    => flash_ncs,
	sdoin    => flash_asdo
);

CORE: entity work.SYS1
port map(
	clk_50 => clk_50,
	reset_sw => reset_sw,
	LED_0 => LED_0,
	LED_1 => LED_1,
	LED_2 => LED_2,
	LED_SD_Error => LED_SD_Error,
	LED_active => LED_active,
	LED_Test => LED_Test,
	sw_strobe => sw_strobe,
	sw_return => sw_return,
	GTB_dips => GTB_dips,
	sw1_dips => sw1_dips,
	sw2_dips => sw2_dips,
	sw_reset => sw_reset,
	sw_outhole => sw_outhole,
	sw_slam => sw_slam,
	ld => ld,
	ds => ds,
	disp_strobes => disp_strobes,
	disp_seg_A => disp_seg_A,
	disp_seg_B => disp_seg_B,
	solenoids => solenoids,
	CS_SDcard => CS_SDcard,
	CS_EEprom => CS_EEprom,
	MOSI => MOSI,
	MISO => MISO,
	CLK => CLK,
	Button_Test => Button_Test,

	-- not on this board: outputs open, inputs at their inactive level
	audio_o => open,
	SB_Test => '1',
	SB_Dip_Return => '1',
	audio_RX => open,
	USB_Rx => open,
	USB_Tx => '1',
	FA_RXD => '1',
	FA_TXD => open,
	FA_CTRL_REQ => '1',

	FLASH_DCLK => flash_dclk,
	FLASH_NCS => flash_ncs,
	FLASH_ASDO => flash_asdo,
	FLASH_DATA0 => flash_data0
);

end rtl;
