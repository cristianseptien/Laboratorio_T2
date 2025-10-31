-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.0.1 Build 232 06/12/2013 Service Pack 1 SJ Web Edition"

-- DATE "10/24/2025 22:32:11"

-- 
-- Device: Altera EP3C120F780C7 Package FBGA780
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIII;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIII.CYCLONEIII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	Parte_E IS
    PORT (
	reset : IN std_logic;
	clock : IN std_logic;
	X : IN std_logic;
	Z3 : OUT std_logic;
	Z2 : OUT std_logic;
	Z1 : OUT std_logic;
	Z0 : OUT std_logic
	);
END Parte_E;

-- Design Ports Information
-- Z3	=>  Location: PIN_L6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Z2	=>  Location: PIN_K8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Z1	=>  Location: PIN_N4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Z0	=>  Location: PIN_L7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_M5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X	=>  Location: PIN_N3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clock	=>  Location: PIN_J2,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF Parte_E IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL ww_clock : std_logic;
SIGNAL ww_X : std_logic;
SIGNAL ww_Z3 : std_logic;
SIGNAL ww_Z2 : std_logic;
SIGNAL ww_Z1 : std_logic;
SIGNAL ww_Z0 : std_logic;
SIGNAL \clock~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clock~input_o\ : std_logic;
SIGNAL \clock~inputclkctrl_outclk\ : std_logic;
SIGNAL \Z3~output_o\ : std_logic;
SIGNAL \Z2~output_o\ : std_logic;
SIGNAL \Z1~output_o\ : std_logic;
SIGNAL \Z0~output_o\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \X~input_o\ : std_logic;
SIGNAL \reg_fstate.D5~0_combout\ : std_logic;
SIGNAL \fstate.D5~q\ : std_logic;
SIGNAL \reg_fstate.D6~0_combout\ : std_logic;
SIGNAL \fstate.D6~q\ : std_logic;
SIGNAL \reg_fstate.D2~0_combout\ : std_logic;
SIGNAL \fstate.D2~q\ : std_logic;
SIGNAL \reg_fstate.D3~0_combout\ : std_logic;
SIGNAL \fstate.D3~q\ : std_logic;
SIGNAL \reg_fstate.D7~0_combout\ : std_logic;
SIGNAL \fstate.D7~q\ : std_logic;
SIGNAL \reg_fstate.D4~0_combout\ : std_logic;
SIGNAL \fstate.D4~q\ : std_logic;
SIGNAL \reg_fstate.D1~0_combout\ : std_logic;
SIGNAL \fstate.D1~q\ : std_logic;
SIGNAL \Z3~0_combout\ : std_logic;
SIGNAL \Z2~0_combout\ : std_logic;
SIGNAL \Z1~0_combout\ : std_logic;
SIGNAL \Z0~0_combout\ : std_logic;
SIGNAL \ALT_INV_Z3~0_combout\ : std_logic;

BEGIN

ww_reset <= reset;
ww_clock <= clock;
ww_X <= X;
Z3 <= ww_Z3;
Z2 <= ww_Z2;
Z1 <= ww_Z1;
Z0 <= ww_Z0;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clock~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clock~input_o\);
\ALT_INV_Z3~0_combout\ <= NOT \Z3~0_combout\;

-- Location: IOIBUF_X0_Y36_N1
\clock~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clock,
	o => \clock~input_o\);

-- Location: CLKCTRL_G4
\clock~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clock~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clock~inputclkctrl_outclk\);

-- Location: IOOBUF_X0_Y47_N23
\Z3~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Z3~0_combout\,
	devoe => ww_devoe,
	o => \Z3~output_o\);

-- Location: IOOBUF_X0_Y48_N2
\Z2~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Z2~0_combout\,
	devoe => ww_devoe,
	o => \Z2~output_o\);

-- Location: IOOBUF_X0_Y46_N16
\Z1~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Z1~0_combout\,
	devoe => ww_devoe,
	o => \Z1~output_o\);

-- Location: IOOBUF_X0_Y47_N16
\Z0~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Z0~0_combout\,
	devoe => ww_devoe,
	o => \Z0~output_o\);

-- Location: IOIBUF_X0_Y47_N1
\reset~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => \reset~input_o\);

-- Location: IOIBUF_X0_Y46_N22
\X~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_X,
	o => \X~input_o\);

-- Location: LCCOMB_X1_Y47_N18
\reg_fstate.D5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_fstate.D5~0_combout\ = (!\reset~input_o\ & (\X~input_o\ & !\fstate.D1~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reset~input_o\,
	datac => \X~input_o\,
	datad => \fstate.D1~q\,
	combout => \reg_fstate.D5~0_combout\);

-- Location: FF_X1_Y47_N19
\fstate.D5\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputclkctrl_outclk\,
	d => \reg_fstate.D5~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fstate.D5~q\);

-- Location: LCCOMB_X1_Y47_N8
\reg_fstate.D6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_fstate.D6~0_combout\ = (!\reset~input_o\ & \fstate.D5~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reset~input_o\,
	datad => \fstate.D5~q\,
	combout => \reg_fstate.D6~0_combout\);

-- Location: FF_X1_Y47_N9
\fstate.D6\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputclkctrl_outclk\,
	d => \reg_fstate.D6~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fstate.D6~q\);

-- Location: LCCOMB_X1_Y47_N28
\reg_fstate.D2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_fstate.D2~0_combout\ = (!\reset~input_o\ & (!\X~input_o\ & !\fstate.D1~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reset~input_o\,
	datac => \X~input_o\,
	datad => \fstate.D1~q\,
	combout => \reg_fstate.D2~0_combout\);

-- Location: FF_X1_Y47_N29
\fstate.D2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputclkctrl_outclk\,
	d => \reg_fstate.D2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fstate.D2~q\);

-- Location: LCCOMB_X1_Y47_N6
\reg_fstate.D3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_fstate.D3~0_combout\ = (!\reset~input_o\ & ((\fstate.D6~q\) # (\fstate.D2~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reset~input_o\,
	datac => \fstate.D6~q\,
	datad => \fstate.D2~q\,
	combout => \reg_fstate.D3~0_combout\);

-- Location: FF_X1_Y47_N7
\fstate.D3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputclkctrl_outclk\,
	d => \reg_fstate.D3~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fstate.D3~q\);

-- Location: LCCOMB_X1_Y47_N4
\reg_fstate.D7~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_fstate.D7~0_combout\ = (!\reset~input_o\ & (\X~input_o\ & \fstate.D3~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reset~input_o\,
	datac => \X~input_o\,
	datad => \fstate.D3~q\,
	combout => \reg_fstate.D7~0_combout\);

-- Location: FF_X1_Y47_N5
\fstate.D7\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputclkctrl_outclk\,
	d => \reg_fstate.D7~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fstate.D7~q\);

-- Location: LCCOMB_X1_Y47_N24
\reg_fstate.D4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_fstate.D4~0_combout\ = (!\reset~input_o\ & (!\X~input_o\ & \fstate.D3~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reset~input_o\,
	datac => \X~input_o\,
	datad => \fstate.D3~q\,
	combout => \reg_fstate.D4~0_combout\);

-- Location: FF_X1_Y47_N25
\fstate.D4\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputclkctrl_outclk\,
	d => \reg_fstate.D4~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fstate.D4~q\);

-- Location: LCCOMB_X1_Y47_N10
\reg_fstate.D1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_fstate.D1~0_combout\ = (!\reset~input_o\ & (!\fstate.D7~q\ & !\fstate.D4~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reset~input_o\,
	datac => \fstate.D7~q\,
	datad => \fstate.D4~q\,
	combout => \reg_fstate.D1~0_combout\);

-- Location: FF_X1_Y47_N11
\fstate.D1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputclkctrl_outclk\,
	d => \reg_fstate.D1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fstate.D1~q\);

-- Location: LCCOMB_X1_Y47_N20
\Z3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Z3~0_combout\ = ((\reset~input_o\) # (\fstate.D2~q\)) # (!\fstate.D1~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \fstate.D1~q\,
	datac => \reset~input_o\,
	datad => \fstate.D2~q\,
	combout => \Z3~0_combout\);

-- Location: LCCOMB_X1_Y47_N14
\Z2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Z2~0_combout\ = (\fstate.D1~q\ & (!\reset~input_o\ & (!\fstate.D4~q\ & !\fstate.D5~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \fstate.D1~q\,
	datab => \reset~input_o\,
	datac => \fstate.D4~q\,
	datad => \fstate.D5~q\,
	combout => \Z2~0_combout\);

-- Location: LCCOMB_X1_Y47_N16
\Z1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Z1~0_combout\ = (!\reset~input_o\ & ((\fstate.D7~q\) # ((\fstate.D3~q\) # (\fstate.D2~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \fstate.D7~q\,
	datab => \fstate.D3~q\,
	datac => \reset~input_o\,
	datad => \fstate.D2~q\,
	combout => \Z1~0_combout\);

-- Location: LCCOMB_X1_Y47_N26
\Z0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Z0~0_combout\ = (!\reset~input_o\ & ((\fstate.D4~q\) # (\fstate.D3~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111000001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \fstate.D4~q\,
	datab => \fstate.D3~q\,
	datac => \reset~input_o\,
	combout => \Z0~0_combout\);

ww_Z3 <= \Z3~output_o\;

ww_Z2 <= \Z2~output_o\;

ww_Z1 <= \Z1~output_o\;

ww_Z0 <= \Z0~output_o\;
END structure;


