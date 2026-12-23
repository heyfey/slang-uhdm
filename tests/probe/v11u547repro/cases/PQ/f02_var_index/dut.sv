// pkgQualVsIpsColons547: v11u547 attack PQ/f02_var_index
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(input logic [1:0] i, output logic [3:0] o);
  assign o = tp::RC[i][4 +: 4];
endmodule
