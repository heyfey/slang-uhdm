// landing 886 z02: stubs with parameter overrides: named, ordered, and values of several kinds
module dut #(parameter SPEED = "TRUE", parameter integer N = 4, parameter [15:0] INIT = 16'hBEEF)
            (input clk, input [3:0] a, output [3:0] y, output [3:0] z, output w);
  localparam [31:0] SPEED_REG = SPEED;
  nodef_a #(.SIM_SPEEDUP(SPEED_REG), .N(N)) A_INST (.CLK(clk), .A(a), .Y(y));
  nodef_b #(8, INIT) B_INST (.CLK(clk), .A(a), .Z(z));
  nodef_c #(.INIT(INIT[7:0]), .W(N + 1), .S("str"), .R(1.5)) C_INST (.CLK(clk), .W(w));
endmodule
