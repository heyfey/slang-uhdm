// pkgQualVsIpsColons547: v11u547 attack PQ/f06_always_comb_operand
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(input logic [3:0] d, output logic [3:0] o);
  always_comb o = tp::RC[2][4 +: 4] ^ d;
endmodule
