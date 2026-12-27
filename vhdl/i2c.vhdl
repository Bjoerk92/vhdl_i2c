------------------------------------------------------------------------------------------------------------------------
-- @file i2c.vhdl
-- @brief Implementation of the I2C 
-- @date
-- @author
------------------------------------------------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.all;

------------------------------------------------------------------------------------------------------------------------
-- ENTITY 
------------------------------------------------------------------------------------------------------------------------

ENTITY i2c IS
    GENERIC (
        fclk : INTEGER := 100_000;      -- Freq. of system clock (in kHz)
        data_rate : INTEGER := 100);    -- Data rate in (in kbps)
         
    PORT (
        -- system signal
        clk:    IN STD_LOGIC;                       -- Clock input
        rst:    IN STD_LOGIC;                       -- Reset input
        en:     IN STD_LOGIC;                       -- Enable input
        rd:     IN STD_LOGIC;                       -- Read mode
        wr:     IN STD_LOGIC;                       -- Write mode
        data:   IN INTEGER RANGE 0 TO 15;

        address: IN STD_LOGIC_VECTOR(6 DOWNTO 0);
        ack_error: OUT STD_LOGIC;

        -- I2C signal
        SCL:    OUT STD_LOGIC;                      -- Clock output
        SDA:    INOUT STD_LOGIC);                   -- Data in-output
END i2c;

------------------------------------------------------------------------------------------------------------------------
-- ARCHITECTURE  
------------------------------------------------------------------------------------------------------------------------

ARCHITECTURE fsm OF I2C IS
--- Constant
CONSTANT divider : INTEGER := (fclk/8)/data_rate;

--- signal
SIGNAL aux_clk : std_logic := '0';


BEGIN
    --- Auxiliary clock ---
    aux_clock : PROCESS(clk)
        VARIABLE count : INTEGER RANGE 0 TO divider;
    BEGIN
        IF (RISING_EDGE(clk)) THEN
            IF en = '1' then
                count := count + 1;
                IF (count = divider) THEN
                    aux_clk <= NOT aux_clk;
                    count := 0;
                END IF;
            END IF;
        END IF;
    END PROCESS aux_clock;


END fsm;
