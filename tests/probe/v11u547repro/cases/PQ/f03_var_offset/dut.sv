// pkgQualVsIpsColons547: v11u547 attack PQ/f03_var_offset
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(input logic [1:0] j, output logic [3:0] o);
  assign o = tp::RC[1][j*4 +: 4];
endmodule
