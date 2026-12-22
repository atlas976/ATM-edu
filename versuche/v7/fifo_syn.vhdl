-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
-- Date        : Tue Dec 22 16:22:19 2026
-- Host        : DESKTOP-0QCBJF5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim fifo_syn.vhdl
-- Design      : fifo
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fifo is
  port (
    data_in : in STD_LOGIC_VECTOR ( 7 downto 0 );
    data_out : out STD_LOGIC_VECTOR ( 7 downto 0 );
    we : in STD_LOGIC;
    re : in STD_LOGIC;
    full : out STD_LOGIC;
    empty : out STD_LOGIC;
    level_reached : out STD_LOGIC;
    clk_in : in STD_LOGIC;
    clk_out : in STD_LOGIC;
    res : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of fifo : entity is true;
  attribute ECO_CHECKSUM : string;
  attribute ECO_CHECKSUM of fifo : entity is "191b98a9";
  attribute ld_depth : integer;
  attribute ld_depth of fifo : entity is 3;
  attribute level : integer;
  attribute level of fifo : entity is 5;
end fifo;

architecture STRUCTURE of fifo is
  signal clk_in_IBUF : STD_LOGIC;
  signal clk_in_IBUF_BUFG : STD_LOGIC;
  signal clk_out_IBUF : STD_LOGIC;
  signal clk_out_IBUF_BUFG : STD_LOGIC;
  signal data_in_IBUF : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal data_out0 : STD_LOGIC;
  signal \data_out[0]_i_2_n_0\ : STD_LOGIC;
  signal \data_out[0]_i_3_n_0\ : STD_LOGIC;
  signal \data_out[1]_i_2_n_0\ : STD_LOGIC;
  signal \data_out[1]_i_3_n_0\ : STD_LOGIC;
  signal \data_out[2]_i_2_n_0\ : STD_LOGIC;
  signal \data_out[2]_i_3_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_2_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_3_n_0\ : STD_LOGIC;
  signal \data_out[4]_i_2_n_0\ : STD_LOGIC;
  signal \data_out[4]_i_3_n_0\ : STD_LOGIC;
  signal \data_out[5]_i_2_n_0\ : STD_LOGIC;
  signal \data_out[5]_i_3_n_0\ : STD_LOGIC;
  signal \data_out[6]_i_2_n_0\ : STD_LOGIC;
  signal \data_out[6]_i_3_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_3_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_4_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_5_n_0\ : STD_LOGIC;
  signal data_out_OBUF : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal empty_OBUF : STD_LOGIC;
  signal empty_OBUF_inst_i_2_n_0 : STD_LOGIC;
  signal empty_OBUF_inst_i_3_n_0 : STD_LOGIC;
  signal full_OBUF : STD_LOGIC;
  signal full_OBUF_inst_i_2_n_0 : STD_LOGIC;
  signal level_reached_OBUF : STD_LOGIC;
  signal level_reached_OBUF_inst_i_2_n_0 : STD_LOGIC;
  signal level_reached_OBUF_inst_i_3_n_0 : STD_LOGIC;
  signal \mem[0]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \mem[0]1\ : STD_LOGIC;
  signal \mem[0][7]_i_1_n_0\ : STD_LOGIC;
  signal \mem[0][7]_i_2_n_0\ : STD_LOGIC;
  signal \mem[1]\ : STD_LOGIC;
  signal \mem[2]\ : STD_LOGIC;
  signal \mem[3]\ : STD_LOGIC;
  signal \mem[4]\ : STD_LOGIC;
  signal \mem[5]\ : STD_LOGIC;
  signal \mem[6]\ : STD_LOGIC;
  signal \mem[7]\ : STD_LOGIC;
  signal \mem_reg[0]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \mem_reg[1]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \mem_reg[2]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \mem_reg[3]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \mem_reg[4]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \mem_reg[5]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \mem_reg[6]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \mem_reg[7]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal p_0_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC;
  signal plusOp : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \plusOp__0\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal re_IBUF : STD_LOGIC;
  signal read_add1 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \read_add2_reg_n_0_[0]\ : STD_LOGIC;
  signal \read_add2_reg_n_0_[1]\ : STD_LOGIC;
  signal \read_add2_reg_n_0_[2]\ : STD_LOGIC;
  signal \read_ptr[0]_i_1_n_0\ : STD_LOGIC;
  signal read_ptr_reg : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal res_IBUF : STD_LOGIC;
  signal we_IBUF : STD_LOGIC;
  signal write_add1 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal write_add2 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \write_ptr_reg_n_0_[0]\ : STD_LOGIC;
  signal \write_ptr_reg_n_0_[1]\ : STD_LOGIC;
  signal \write_ptr_reg_n_0_[2]\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \read_ptr[0]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \read_ptr[1]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \read_ptr[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \read_ptr[3]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \write_ptr[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \write_ptr[3]_i_2\ : label is "soft_lutpair1";
begin
clk_in_IBUF_BUFG_inst: unisim.vcomponents.BUFG
     port map (
      I => clk_in_IBUF,
      O => clk_in_IBUF_BUFG
    );
clk_in_IBUF_inst: unisim.vcomponents.IBUF
     port map (
      I => clk_in,
      O => clk_in_IBUF
    );
clk_out_IBUF_BUFG_inst: unisim.vcomponents.BUFG
     port map (
      I => clk_out_IBUF,
      O => clk_out_IBUF_BUFG
    );
clk_out_IBUF_inst: unisim.vcomponents.IBUF
     port map (
      I => clk_out,
      O => clk_out_IBUF
    );
\data_in_IBUF[0]_inst\: unisim.vcomponents.IBUF
     port map (
      I => data_in(0),
      O => data_in_IBUF(0)
    );
\data_in_IBUF[1]_inst\: unisim.vcomponents.IBUF
     port map (
      I => data_in(1),
      O => data_in_IBUF(1)
    );
\data_in_IBUF[2]_inst\: unisim.vcomponents.IBUF
     port map (
      I => data_in(2),
      O => data_in_IBUF(2)
    );
\data_in_IBUF[3]_inst\: unisim.vcomponents.IBUF
     port map (
      I => data_in(3),
      O => data_in_IBUF(3)
    );
\data_in_IBUF[4]_inst\: unisim.vcomponents.IBUF
     port map (
      I => data_in(4),
      O => data_in_IBUF(4)
    );
\data_in_IBUF[5]_inst\: unisim.vcomponents.IBUF
     port map (
      I => data_in(5),
      O => data_in_IBUF(5)
    );
\data_in_IBUF[6]_inst\: unisim.vcomponents.IBUF
     port map (
      I => data_in(6),
      O => data_in_IBUF(6)
    );
\data_in_IBUF[7]_inst\: unisim.vcomponents.IBUF
     port map (
      I => data_in(7),
      O => data_in_IBUF(7)
    );
\data_out[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[1]\(0),
      I1 => \mem_reg[3]\(0),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[0]\(0),
      I5 => \mem_reg[2]\(0),
      O => \data_out[0]_i_2_n_0\
    );
\data_out[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[5]\(0),
      I1 => \mem_reg[7]\(0),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[4]\(0),
      I5 => \mem_reg[6]\(0),
      O => \data_out[0]_i_3_n_0\
    );
\data_out[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[1]\(1),
      I1 => \mem_reg[3]\(1),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[0]\(1),
      I5 => \mem_reg[2]\(1),
      O => \data_out[1]_i_2_n_0\
    );
\data_out[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[5]\(1),
      I1 => \mem_reg[7]\(1),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[4]\(1),
      I5 => \mem_reg[6]\(1),
      O => \data_out[1]_i_3_n_0\
    );
\data_out[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[1]\(2),
      I1 => \mem_reg[3]\(2),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[0]\(2),
      I5 => \mem_reg[2]\(2),
      O => \data_out[2]_i_2_n_0\
    );
\data_out[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[5]\(2),
      I1 => \mem_reg[7]\(2),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[4]\(2),
      I5 => \mem_reg[6]\(2),
      O => \data_out[2]_i_3_n_0\
    );
\data_out[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[1]\(3),
      I1 => \mem_reg[3]\(3),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[0]\(3),
      I5 => \mem_reg[2]\(3),
      O => \data_out[3]_i_2_n_0\
    );
\data_out[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[5]\(3),
      I1 => \mem_reg[7]\(3),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[4]\(3),
      I5 => \mem_reg[6]\(3),
      O => \data_out[3]_i_3_n_0\
    );
\data_out[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[1]\(4),
      I1 => \mem_reg[3]\(4),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[0]\(4),
      I5 => \mem_reg[2]\(4),
      O => \data_out[4]_i_2_n_0\
    );
\data_out[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[5]\(4),
      I1 => \mem_reg[7]\(4),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[4]\(4),
      I5 => \mem_reg[6]\(4),
      O => \data_out[4]_i_3_n_0\
    );
\data_out[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[1]\(5),
      I1 => \mem_reg[3]\(5),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[0]\(5),
      I5 => \mem_reg[2]\(5),
      O => \data_out[5]_i_2_n_0\
    );
\data_out[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[5]\(5),
      I1 => \mem_reg[7]\(5),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[4]\(5),
      I5 => \mem_reg[6]\(5),
      O => \data_out[5]_i_3_n_0\
    );
\data_out[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[1]\(6),
      I1 => \mem_reg[3]\(6),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[0]\(6),
      I5 => \mem_reg[2]\(6),
      O => \data_out[6]_i_2_n_0\
    );
\data_out[6]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[5]\(6),
      I1 => \mem_reg[7]\(6),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[4]\(6),
      I5 => \mem_reg[6]\(6),
      O => \data_out[6]_i_3_n_0\
    );
\data_out[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"28AA"
    )
        port map (
      I0 => re_IBUF,
      I1 => write_add2(3),
      I2 => read_ptr_reg(3),
      I3 => \data_out[7]_i_3_n_0\,
      O => data_out0
    );
\data_out[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => write_add2(0),
      I1 => read_ptr_reg(0),
      I2 => write_add2(2),
      I3 => read_ptr_reg(2),
      I4 => read_ptr_reg(1),
      I5 => write_add2(1),
      O => \data_out[7]_i_3_n_0\
    );
\data_out[7]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[1]\(7),
      I1 => \mem_reg[3]\(7),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[0]\(7),
      I5 => \mem_reg[2]\(7),
      O => \data_out[7]_i_4_n_0\
    );
\data_out[7]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAFFCAF0CA0FCA00"
    )
        port map (
      I0 => \mem_reg[5]\(7),
      I1 => \mem_reg[7]\(7),
      I2 => read_ptr_reg(1),
      I3 => read_ptr_reg(0),
      I4 => \mem_reg[4]\(7),
      I5 => \mem_reg[6]\(7),
      O => \data_out[7]_i_5_n_0\
    );
\data_out_OBUF[0]_inst\: unisim.vcomponents.OBUF
     port map (
      I => data_out_OBUF(0),
      O => data_out(0)
    );
\data_out_OBUF[1]_inst\: unisim.vcomponents.OBUF
     port map (
      I => data_out_OBUF(1),
      O => data_out(1)
    );
\data_out_OBUF[2]_inst\: unisim.vcomponents.OBUF
     port map (
      I => data_out_OBUF(2),
      O => data_out(2)
    );
\data_out_OBUF[3]_inst\: unisim.vcomponents.OBUF
     port map (
      I => data_out_OBUF(3),
      O => data_out(3)
    );
\data_out_OBUF[4]_inst\: unisim.vcomponents.OBUF
     port map (
      I => data_out_OBUF(4),
      O => data_out(4)
    );
\data_out_OBUF[5]_inst\: unisim.vcomponents.OBUF
     port map (
      I => data_out_OBUF(5),
      O => data_out(5)
    );
\data_out_OBUF[6]_inst\: unisim.vcomponents.OBUF
     port map (
      I => data_out_OBUF(6),
      O => data_out(6)
    );
\data_out_OBUF[7]_inst\: unisim.vcomponents.OBUF
     port map (
      I => data_out_OBUF(7),
      O => data_out(7)
    );
\data_out_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk_out_IBUF_BUFG,
      CE => data_out0,
      CLR => res_IBUF,
      D => \mem[0]\(0),
      Q => data_out_OBUF(0)
    );
\data_out_reg[0]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_out[0]_i_2_n_0\,
      I1 => \data_out[0]_i_3_n_0\,
      O => \mem[0]\(0),
      S => read_ptr_reg(2)
    );
\data_out_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk_out_IBUF_BUFG,
      CE => data_out0,
      CLR => res_IBUF,
      D => \mem[0]\(1),
      Q => data_out_OBUF(1)
    );
\data_out_reg[1]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_out[1]_i_2_n_0\,
      I1 => \data_out[1]_i_3_n_0\,
      O => \mem[0]\(1),
      S => read_ptr_reg(2)
    );
\data_out_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk_out_IBUF_BUFG,
      CE => data_out0,
      CLR => res_IBUF,
      D => \mem[0]\(2),
      Q => data_out_OBUF(2)
    );
\data_out_reg[2]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_out[2]_i_2_n_0\,
      I1 => \data_out[2]_i_3_n_0\,
      O => \mem[0]\(2),
      S => read_ptr_reg(2)
    );
\data_out_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk_out_IBUF_BUFG,
      CE => data_out0,
      CLR => res_IBUF,
      D => \mem[0]\(3),
      Q => data_out_OBUF(3)
    );
\data_out_reg[3]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_out[3]_i_2_n_0\,
      I1 => \data_out[3]_i_3_n_0\,
      O => \mem[0]\(3),
      S => read_ptr_reg(2)
    );
\data_out_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk_out_IBUF_BUFG,
      CE => data_out0,
      CLR => res_IBUF,
      D => \mem[0]\(4),
      Q => data_out_OBUF(4)
    );
\data_out_reg[4]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_out[4]_i_2_n_0\,
      I1 => \data_out[4]_i_3_n_0\,
      O => \mem[0]\(4),
      S => read_ptr_reg(2)
    );
\data_out_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk_out_IBUF_BUFG,
      CE => data_out0,
      CLR => res_IBUF,
      D => \mem[0]\(5),
      Q => data_out_OBUF(5)
    );
\data_out_reg[5]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_out[5]_i_2_n_0\,
      I1 => \data_out[5]_i_3_n_0\,
      O => \mem[0]\(5),
      S => read_ptr_reg(2)
    );
\data_out_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk_out_IBUF_BUFG,
      CE => data_out0,
      CLR => res_IBUF,
      D => \mem[0]\(6),
      Q => data_out_OBUF(6)
    );
\data_out_reg[6]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_out[6]_i_2_n_0\,
      I1 => \data_out[6]_i_3_n_0\,
      O => \mem[0]\(6),
      S => read_ptr_reg(2)
    );
\data_out_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk_out_IBUF_BUFG,
      CE => data_out0,
      CLR => res_IBUF,
      D => \mem[0]\(7),
      Q => data_out_OBUF(7)
    );
\data_out_reg[7]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_out[7]_i_4_n_0\,
      I1 => \data_out[7]_i_5_n_0\,
      O => \mem[0]\(7),
      S => read_ptr_reg(2)
    );
empty_OBUF_inst: unisim.vcomponents.OBUF
     port map (
      I => empty_OBUF,
      O => empty
    );
empty_OBUF_inst_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9000009000000000"
    )
        port map (
      I0 => write_add2(1),
      I1 => read_ptr_reg(1),
      I2 => empty_OBUF_inst_i_2_n_0,
      I3 => read_ptr_reg(0),
      I4 => write_add2(0),
      I5 => empty_OBUF_inst_i_3_n_0,
      O => empty_OBUF
    );
empty_OBUF_inst_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => write_add2(2),
      I1 => read_ptr_reg(2),
      O => empty_OBUF_inst_i_2_n_0
    );
empty_OBUF_inst_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => write_add2(3),
      I1 => read_ptr_reg(3),
      O => empty_OBUF_inst_i_3_n_0
    );
full_OBUF_inst: unisim.vcomponents.OBUF
     port map (
      I => full_OBUF,
      O => full
    );
full_OBUF_inst_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"60060000"
    )
        port map (
      I0 => p_0_in,
      I1 => p_1_in,
      I2 => \read_add2_reg_n_0_[2]\,
      I3 => \write_ptr_reg_n_0_[2]\,
      I4 => full_OBUF_inst_i_2_n_0,
      O => full_OBUF
    );
full_OBUF_inst_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \write_ptr_reg_n_0_[0]\,
      I1 => \read_add2_reg_n_0_[0]\,
      I2 => \write_ptr_reg_n_0_[1]\,
      I3 => \read_add2_reg_n_0_[1]\,
      O => full_OBUF_inst_i_2_n_0
    );
level_reached_OBUF_inst: unisim.vcomponents.OBUF
     port map (
      I => level_reached_OBUF,
      O => level_reached
    );
level_reached_OBUF_inst_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"66F6F966F96699F9"
    )
        port map (
      I0 => read_ptr_reg(3),
      I1 => write_add2(3),
      I2 => level_reached_OBUF_inst_i_2_n_0,
      I3 => read_ptr_reg(2),
      I4 => write_add2(2),
      I5 => level_reached_OBUF_inst_i_3_n_0,
      O => level_reached_OBUF
    );
level_reached_OBUF_inst_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6FF6"
    )
        port map (
      I0 => write_add2(1),
      I1 => read_ptr_reg(1),
      I2 => read_ptr_reg(0),
      I3 => write_add2(0),
      O => level_reached_OBUF_inst_i_2_n_0
    );
level_reached_OBUF_inst_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DF45"
    )
        port map (
      I0 => read_ptr_reg(1),
      I1 => write_add2(0),
      I2 => read_ptr_reg(0),
      I3 => write_add2(1),
      O => level_reached_OBUF_inst_i_3_n_0
    );
\mem[0][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000010001000100"
    )
        port map (
      I0 => \write_ptr_reg_n_0_[1]\,
      I1 => \write_ptr_reg_n_0_[0]\,
      I2 => \write_ptr_reg_n_0_[2]\,
      I3 => we_IBUF,
      I4 => full_OBUF_inst_i_2_n_0,
      I5 => \mem[0][7]_i_2_n_0\,
      O => \mem[0][7]_i_1_n_0\
    );
\mem[0][7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0990"
    )
        port map (
      I0 => \write_ptr_reg_n_0_[2]\,
      I1 => \read_add2_reg_n_0_[2]\,
      I2 => p_1_in,
      I3 => p_0_in,
      O => \mem[0][7]_i_2_n_0\
    );
\mem[1][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000040004000400"
    )
        port map (
      I0 => \write_ptr_reg_n_0_[1]\,
      I1 => \write_ptr_reg_n_0_[0]\,
      I2 => \write_ptr_reg_n_0_[2]\,
      I3 => we_IBUF,
      I4 => full_OBUF_inst_i_2_n_0,
      I5 => \mem[0][7]_i_2_n_0\,
      O => \mem[1]\
    );
\mem[2][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000040004000400"
    )
        port map (
      I0 => \write_ptr_reg_n_0_[0]\,
      I1 => \write_ptr_reg_n_0_[1]\,
      I2 => \write_ptr_reg_n_0_[2]\,
      I3 => we_IBUF,
      I4 => full_OBUF_inst_i_2_n_0,
      I5 => \mem[0][7]_i_2_n_0\,
      O => \mem[2]\
    );
\mem[3][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0444000000000000"
    )
        port map (
      I0 => \write_ptr_reg_n_0_[2]\,
      I1 => we_IBUF,
      I2 => full_OBUF_inst_i_2_n_0,
      I3 => \mem[0][7]_i_2_n_0\,
      I4 => \write_ptr_reg_n_0_[0]\,
      I5 => \write_ptr_reg_n_0_[1]\,
      O => \mem[3]\
    );
\mem[4][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000100010001000"
    )
        port map (
      I0 => \write_ptr_reg_n_0_[1]\,
      I1 => \write_ptr_reg_n_0_[0]\,
      I2 => \write_ptr_reg_n_0_[2]\,
      I3 => we_IBUF,
      I4 => full_OBUF_inst_i_2_n_0,
      I5 => \mem[0][7]_i_2_n_0\,
      O => \mem[4]\
    );
\mem[5][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000400040004000"
    )
        port map (
      I0 => \write_ptr_reg_n_0_[1]\,
      I1 => \write_ptr_reg_n_0_[0]\,
      I2 => \write_ptr_reg_n_0_[2]\,
      I3 => we_IBUF,
      I4 => full_OBUF_inst_i_2_n_0,
      I5 => \mem[0][7]_i_2_n_0\,
      O => \mem[5]\
    );
\mem[6][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000400040004000"
    )
        port map (
      I0 => \write_ptr_reg_n_0_[0]\,
      I1 => \write_ptr_reg_n_0_[1]\,
      I2 => \write_ptr_reg_n_0_[2]\,
      I3 => we_IBUF,
      I4 => full_OBUF_inst_i_2_n_0,
      I5 => \mem[0][7]_i_2_n_0\,
      O => \mem[6]\
    );
\mem[7][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000800080008000"
    )
        port map (
      I0 => \write_ptr_reg_n_0_[1]\,
      I1 => \write_ptr_reg_n_0_[0]\,
      I2 => \write_ptr_reg_n_0_[2]\,
      I3 => we_IBUF,
      I4 => full_OBUF_inst_i_2_n_0,
      I5 => \mem[0][7]_i_2_n_0\,
      O => \mem[7]\
    );
\mem_reg[0][0]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[0][7]_i_1_n_0\,
      CLR => res_IBUF,
      D => data_in_IBUF(0),
      Q => \mem_reg[0]\(0)
    );
\mem_reg[0][1]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[0][7]_i_1_n_0\,
      CLR => res_IBUF,
      D => data_in_IBUF(1),
      Q => \mem_reg[0]\(1)
    );
\mem_reg[0][2]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[0][7]_i_1_n_0\,
      CLR => res_IBUF,
      D => data_in_IBUF(2),
      Q => \mem_reg[0]\(2)
    );
\mem_reg[0][3]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[0][7]_i_1_n_0\,
      CLR => res_IBUF,
      D => data_in_IBUF(3),
      Q => \mem_reg[0]\(3)
    );
\mem_reg[0][4]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[0][7]_i_1_n_0\,
      CLR => res_IBUF,
      D => data_in_IBUF(4),
      Q => \mem_reg[0]\(4)
    );
\mem_reg[0][5]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[0][7]_i_1_n_0\,
      CLR => res_IBUF,
      D => data_in_IBUF(5),
      Q => \mem_reg[0]\(5)
    );
\mem_reg[0][6]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[0][7]_i_1_n_0\,
      CLR => res_IBUF,
      D => data_in_IBUF(6),
      Q => \mem_reg[0]\(6)
    );
\mem_reg[0][7]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[0][7]_i_1_n_0\,
      CLR => res_IBUF,
      D => data_in_IBUF(7),
      Q => \mem_reg[0]\(7)
    );
\mem_reg[1][0]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[1]\,
      CLR => res_IBUF,
      D => data_in_IBUF(0),
      Q => \mem_reg[1]\(0)
    );
\mem_reg[1][1]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[1]\,
      CLR => res_IBUF,
      D => data_in_IBUF(1),
      Q => \mem_reg[1]\(1)
    );
\mem_reg[1][2]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[1]\,
      CLR => res_IBUF,
      D => data_in_IBUF(2),
      Q => \mem_reg[1]\(2)
    );
\mem_reg[1][3]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[1]\,
      CLR => res_IBUF,
      D => data_in_IBUF(3),
      Q => \mem_reg[1]\(3)
    );
\mem_reg[1][4]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[1]\,
      CLR => res_IBUF,
      D => data_in_IBUF(4),
      Q => \mem_reg[1]\(4)
    );
\mem_reg[1][5]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[1]\,
      CLR => res_IBUF,
      D => data_in_IBUF(5),
      Q => \mem_reg[1]\(5)
    );
\mem_reg[1][6]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[1]\,
      CLR => res_IBUF,
      D => data_in_IBUF(6),
      Q => \mem_reg[1]\(6)
    );
\mem_reg[1][7]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[1]\,
      CLR => res_IBUF,
      D => data_in_IBUF(7),
      Q => \mem_reg[1]\(7)
    );
\mem_reg[2][0]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[2]\,
      CLR => res_IBUF,
      D => data_in_IBUF(0),
      Q => \mem_reg[2]\(0)
    );
\mem_reg[2][1]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[2]\,
      CLR => res_IBUF,
      D => data_in_IBUF(1),
      Q => \mem_reg[2]\(1)
    );
\mem_reg[2][2]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[2]\,
      CLR => res_IBUF,
      D => data_in_IBUF(2),
      Q => \mem_reg[2]\(2)
    );
\mem_reg[2][3]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[2]\,
      CLR => res_IBUF,
      D => data_in_IBUF(3),
      Q => \mem_reg[2]\(3)
    );
\mem_reg[2][4]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[2]\,
      CLR => res_IBUF,
      D => data_in_IBUF(4),
      Q => \mem_reg[2]\(4)
    );
\mem_reg[2][5]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[2]\,
      CLR => res_IBUF,
      D => data_in_IBUF(5),
      Q => \mem_reg[2]\(5)
    );
\mem_reg[2][6]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[2]\,
      CLR => res_IBUF,
      D => data_in_IBUF(6),
      Q => \mem_reg[2]\(6)
    );
\mem_reg[2][7]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[2]\,
      CLR => res_IBUF,
      D => data_in_IBUF(7),
      Q => \mem_reg[2]\(7)
    );
\mem_reg[3][0]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[3]\,
      CLR => res_IBUF,
      D => data_in_IBUF(0),
      Q => \mem_reg[3]\(0)
    );
\mem_reg[3][1]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[3]\,
      CLR => res_IBUF,
      D => data_in_IBUF(1),
      Q => \mem_reg[3]\(1)
    );
\mem_reg[3][2]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[3]\,
      CLR => res_IBUF,
      D => data_in_IBUF(2),
      Q => \mem_reg[3]\(2)
    );
\mem_reg[3][3]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[3]\,
      CLR => res_IBUF,
      D => data_in_IBUF(3),
      Q => \mem_reg[3]\(3)
    );
\mem_reg[3][4]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[3]\,
      CLR => res_IBUF,
      D => data_in_IBUF(4),
      Q => \mem_reg[3]\(4)
    );
\mem_reg[3][5]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[3]\,
      CLR => res_IBUF,
      D => data_in_IBUF(5),
      Q => \mem_reg[3]\(5)
    );
\mem_reg[3][6]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[3]\,
      CLR => res_IBUF,
      D => data_in_IBUF(6),
      Q => \mem_reg[3]\(6)
    );
\mem_reg[3][7]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[3]\,
      CLR => res_IBUF,
      D => data_in_IBUF(7),
      Q => \mem_reg[3]\(7)
    );
\mem_reg[4][0]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[4]\,
      CLR => res_IBUF,
      D => data_in_IBUF(0),
      Q => \mem_reg[4]\(0)
    );
\mem_reg[4][1]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[4]\,
      CLR => res_IBUF,
      D => data_in_IBUF(1),
      Q => \mem_reg[4]\(1)
    );
\mem_reg[4][2]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[4]\,
      CLR => res_IBUF,
      D => data_in_IBUF(2),
      Q => \mem_reg[4]\(2)
    );
\mem_reg[4][3]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[4]\,
      CLR => res_IBUF,
      D => data_in_IBUF(3),
      Q => \mem_reg[4]\(3)
    );
\mem_reg[4][4]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[4]\,
      CLR => res_IBUF,
      D => data_in_IBUF(4),
      Q => \mem_reg[4]\(4)
    );
\mem_reg[4][5]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[4]\,
      CLR => res_IBUF,
      D => data_in_IBUF(5),
      Q => \mem_reg[4]\(5)
    );
\mem_reg[4][6]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[4]\,
      CLR => res_IBUF,
      D => data_in_IBUF(6),
      Q => \mem_reg[4]\(6)
    );
\mem_reg[4][7]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[4]\,
      CLR => res_IBUF,
      D => data_in_IBUF(7),
      Q => \mem_reg[4]\(7)
    );
\mem_reg[5][0]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[5]\,
      CLR => res_IBUF,
      D => data_in_IBUF(0),
      Q => \mem_reg[5]\(0)
    );
\mem_reg[5][1]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[5]\,
      CLR => res_IBUF,
      D => data_in_IBUF(1),
      Q => \mem_reg[5]\(1)
    );
\mem_reg[5][2]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[5]\,
      CLR => res_IBUF,
      D => data_in_IBUF(2),
      Q => \mem_reg[5]\(2)
    );
\mem_reg[5][3]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[5]\,
      CLR => res_IBUF,
      D => data_in_IBUF(3),
      Q => \mem_reg[5]\(3)
    );
\mem_reg[5][4]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[5]\,
      CLR => res_IBUF,
      D => data_in_IBUF(4),
      Q => \mem_reg[5]\(4)
    );
\mem_reg[5][5]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[5]\,
      CLR => res_IBUF,
      D => data_in_IBUF(5),
      Q => \mem_reg[5]\(5)
    );
\mem_reg[5][6]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[5]\,
      CLR => res_IBUF,
      D => data_in_IBUF(6),
      Q => \mem_reg[5]\(6)
    );
\mem_reg[5][7]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[5]\,
      CLR => res_IBUF,
      D => data_in_IBUF(7),
      Q => \mem_reg[5]\(7)
    );
\mem_reg[6][0]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[6]\,
      CLR => res_IBUF,
      D => data_in_IBUF(0),
      Q => \mem_reg[6]\(0)
    );
\mem_reg[6][1]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[6]\,
      CLR => res_IBUF,
      D => data_in_IBUF(1),
      Q => \mem_reg[6]\(1)
    );
\mem_reg[6][2]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[6]\,
      CLR => res_IBUF,
      D => data_in_IBUF(2),
      Q => \mem_reg[6]\(2)
    );
\mem_reg[6][3]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[6]\,
      CLR => res_IBUF,
      D => data_in_IBUF(3),
      Q => \mem_reg[6]\(3)
    );
\mem_reg[6][4]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[6]\,
      CLR => res_IBUF,
      D => data_in_IBUF(4),
      Q => \mem_reg[6]\(4)
    );
\mem_reg[6][5]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[6]\,
      CLR => res_IBUF,
      D => data_in_IBUF(5),
      Q => \mem_reg[6]\(5)
    );
\mem_reg[6][6]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[6]\,
      CLR => res_IBUF,
      D => data_in_IBUF(6),
      Q => \mem_reg[6]\(6)
    );
\mem_reg[6][7]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[6]\,
      CLR => res_IBUF,
      D => data_in_IBUF(7),
      Q => \mem_reg[6]\(7)
    );
\mem_reg[7][0]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[7]\,
      CLR => res_IBUF,
      D => data_in_IBUF(0),
      Q => \mem_reg[7]\(0)
    );
\mem_reg[7][1]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[7]\,
      CLR => res_IBUF,
      D => data_in_IBUF(1),
      Q => \mem_reg[7]\(1)
    );
\mem_reg[7][2]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[7]\,
      CLR => res_IBUF,
      D => data_in_IBUF(2),
      Q => \mem_reg[7]\(2)
    );
\mem_reg[7][3]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[7]\,
      CLR => res_IBUF,
      D => data_in_IBUF(3),
      Q => \mem_reg[7]\(3)
    );
\mem_reg[7][4]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[7]\,
      CLR => res_IBUF,
      D => data_in_IBUF(4),
      Q => \mem_reg[7]\(4)
    );
\mem_reg[7][5]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[7]\,
      CLR => res_IBUF,
      D => data_in_IBUF(5),
      Q => \mem_reg[7]\(5)
    );
\mem_reg[7][6]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[7]\,
      CLR => res_IBUF,
      D => data_in_IBUF(6),
      Q => \mem_reg[7]\(6)
    );
\mem_reg[7][7]\: unisim.vcomponents.FDCE
     port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[7]\,
      CLR => res_IBUF,
      D => data_in_IBUF(7),
      Q => \mem_reg[7]\(7)
    );
re_IBUF_inst: unisim.vcomponents.IBUF
     port map (
      I => re,
      O => re_IBUF
    );
\read_add1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_in_IBUF_BUFG,
      CE => '1',
      D => read_ptr_reg(0),
      Q => read_add1(0),
      R => '0'
    );
\read_add1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_in_IBUF_BUFG,
      CE => '1',
      D => read_ptr_reg(1),
      Q => read_add1(1),
      R => '0'
    );
\read_add1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_in_IBUF_BUFG,
      CE => '1',
      D => read_ptr_reg(2),
      Q => read_add1(2),
      R => '0'
    );
\read_add1_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_in_IBUF_BUFG,
      CE => '1',
      D => read_ptr_reg(3),
      Q => read_add1(3),
      R => '0'
    );
\read_add2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_in_IBUF_BUFG,
      CE => '1',
      D => read_add1(0),
      Q => \read_add2_reg_n_0_[0]\,
      R => '0'
    );
\read_add2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_in_IBUF_BUFG,
      CE => '1',
      D => read_add1(1),
      Q => \read_add2_reg_n_0_[1]\,
      R => '0'
    );
\read_add2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_in_IBUF_BUFG,
      CE => '1',
      D => read_add1(2),
      Q => \read_add2_reg_n_0_[2]\,
      R => '0'
    );
\read_add2_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_in_IBUF_BUFG,
      CE => '1',
      D => read_add1(3),
      Q => p_0_in,
      R => '0'
    );
\read_ptr[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => read_ptr_reg(0),
      O => \read_ptr[0]_i_1_n_0\
    );
\read_ptr[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => read_ptr_reg(0),
      I1 => read_ptr_reg(1),
      O => plusOp(1)
    );
\read_ptr[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => read_ptr_reg(1),
      I1 => read_ptr_reg(0),
      I2 => read_ptr_reg(2),
      O => plusOp(2)
    );
\read_ptr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => read_ptr_reg(0),
      I1 => read_ptr_reg(1),
      I2 => read_ptr_reg(2),
      I3 => read_ptr_reg(3),
      O => plusOp(3)
    );
\read_ptr_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_out_IBUF_BUFG,
      CE => data_out0,
      CLR => res_IBUF,
      D => \read_ptr[0]_i_1_n_0\,
      Q => read_ptr_reg(0)
    );
\read_ptr_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_out_IBUF_BUFG,
      CE => data_out0,
      CLR => res_IBUF,
      D => plusOp(1),
      Q => read_ptr_reg(1)
    );
\read_ptr_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_out_IBUF_BUFG,
      CE => data_out0,
      CLR => res_IBUF,
      D => plusOp(2),
      Q => read_ptr_reg(2)
    );
\read_ptr_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_out_IBUF_BUFG,
      CE => data_out0,
      CLR => res_IBUF,
      D => plusOp(3),
      Q => read_ptr_reg(3)
    );
res_IBUF_inst: unisim.vcomponents.IBUF
     port map (
      I => res,
      O => res_IBUF
    );
we_IBUF_inst: unisim.vcomponents.IBUF
     port map (
      I => we,
      O => we_IBUF
    );
\write_add1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_out_IBUF_BUFG,
      CE => '1',
      D => \write_ptr_reg_n_0_[0]\,
      Q => write_add1(0),
      R => '0'
    );
\write_add1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_out_IBUF_BUFG,
      CE => '1',
      D => \write_ptr_reg_n_0_[1]\,
      Q => write_add1(1),
      R => '0'
    );
\write_add1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_out_IBUF_BUFG,
      CE => '1',
      D => \write_ptr_reg_n_0_[2]\,
      Q => write_add1(2),
      R => '0'
    );
\write_add1_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_out_IBUF_BUFG,
      CE => '1',
      D => p_1_in,
      Q => write_add1(3),
      R => '0'
    );
\write_add2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_out_IBUF_BUFG,
      CE => '1',
      D => write_add1(0),
      Q => write_add2(0),
      R => '0'
    );
\write_add2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_out_IBUF_BUFG,
      CE => '1',
      D => write_add1(1),
      Q => write_add2(1),
      R => '0'
    );
\write_add2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_out_IBUF_BUFG,
      CE => '1',
      D => write_add1(2),
      Q => write_add2(2),
      R => '0'
    );
\write_add2_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_out_IBUF_BUFG,
      CE => '1',
      D => write_add1(3),
      Q => write_add2(3),
      R => '0'
    );
\write_ptr[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \write_ptr_reg_n_0_[0]\,
      O => \plusOp__0\(0)
    );
\write_ptr[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \write_ptr_reg_n_0_[0]\,
      I1 => \write_ptr_reg_n_0_[1]\,
      O => \plusOp__0\(1)
    );
\write_ptr[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \write_ptr_reg_n_0_[0]\,
      I1 => \write_ptr_reg_n_0_[1]\,
      I2 => \write_ptr_reg_n_0_[2]\,
      O => \plusOp__0\(2)
    );
\write_ptr[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAA2AA22AA2AAAA"
    )
        port map (
      I0 => we_IBUF,
      I1 => full_OBUF_inst_i_2_n_0,
      I2 => \write_ptr_reg_n_0_[2]\,
      I3 => \read_add2_reg_n_0_[2]\,
      I4 => p_1_in,
      I5 => p_0_in,
      O => \mem[0]1\
    );
\write_ptr[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \write_ptr_reg_n_0_[1]\,
      I1 => \write_ptr_reg_n_0_[0]\,
      I2 => \write_ptr_reg_n_0_[2]\,
      I3 => p_1_in,
      O => \plusOp__0\(3)
    );
\write_ptr_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[0]1\,
      CLR => res_IBUF,
      D => \plusOp__0\(0),
      Q => \write_ptr_reg_n_0_[0]\
    );
\write_ptr_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[0]1\,
      CLR => res_IBUF,
      D => \plusOp__0\(1),
      Q => \write_ptr_reg_n_0_[1]\
    );
\write_ptr_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[0]1\,
      CLR => res_IBUF,
      D => \plusOp__0\(2),
      Q => \write_ptr_reg_n_0_[2]\
    );
\write_ptr_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_in_IBUF_BUFG,
      CE => \mem[0]1\,
      CLR => res_IBUF,
      D => \plusOp__0\(3),
      Q => p_1_in
    );
end STRUCTURE;
