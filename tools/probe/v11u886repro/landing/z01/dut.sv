// landing 886 z01: a stub in a bare generate block whose actuals are variables that hold parameter values
module dut #(parameter integer DATA_WIDTH = 8, parameter MODE = "FAST", parameter [3:0] CFG = 4'b1010,
             parameter real RATE = 2.5) (input clk, input [7:0] d, output [7:0] q);
  localparam [7:0] DATA_WIDTH_REG = DATA_WIDTH;
  localparam [39:0] MODE_REG = MODE;
  localparam [3:0] CFG_REG = CFG;
  localparam [63:0] RATE_BIN = $realtobits(RATE);
  reg [0:0] en_reg = 1'b1;
  integer cnt_int = 3;
  generate
    nodef_core CORE_INST (
      .DATA_WIDTH (DATA_WIDTH_REG),
      .MODE (MODE_REG),
      .CFG (CFG_REG),
      .RATE (RATE_BIN),
      .EN (en_reg),
      .CNT (cnt_int),
      .CLK (clk),
      .D (d),
      .Q (q)
    );
  endgenerate
endmodule
