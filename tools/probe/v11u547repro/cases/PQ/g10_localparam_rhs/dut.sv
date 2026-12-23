// pkgQualVsIpsColons547: v11u547 attack PQ/g10_localparam_rhs
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(input logic clk, input logic [3:0] d, output logic [3:0] o);
  localparam logic [3:0] L = tp::RC[1][0 +: 4];
  assign o = L ^ d;
endmodule
