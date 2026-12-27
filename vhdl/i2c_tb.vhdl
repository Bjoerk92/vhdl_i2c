------------------------------------------------------------------------------------------------------------------------
-- @file i2c.vhdl
-- @brief Implementation of the I2C 
-- @date
-- @author
------------------------------------------------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity i2c_tb is 
end entity i2c_tb;

architecture behaviour of i2c_tb is
    
    signal clk     : std_logic := '0'; 
    signal ack_error : std_logic := '0';
    signal scl :    std_logic := '0';
    signal sda :    std_logic := '0';
    signal en :     std_logic := '0';

    component i2c is
        port (
            clk : in std_logic;
            rst : in std_logic;
            en  : in std_logic;
            rd  : in std_logic;
            wr  : in std_logic;

            data : in integer range 0 to 15;

            address : in std_logic_vector(6 downto 0);
            ack_error : out std_logic;

            scl : out std_logic;
            sda : inout std_logic
        );
    end component;


begin

    clk <= not clk after 5 ns; -- Clock period of 10 ns (100 MHz)

    uut : i2c
        port map (
            clk => clk,
            rst => '0',
            en => en,
            rd => '0',
            wr => '0',

            data => 15,
            address => "0100000",

            ack_error => ack_error,

            scl => scl,
            sda => sda

        );

    sim_proc : process
    begin
        wait for 5 ns;
        en <= '1';
        wait;
    end process sim_proc;

end architecture behaviour;