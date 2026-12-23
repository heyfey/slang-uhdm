// pkgQualVsIpsColons547: v11u547 attack PQ/f05_ternary
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(input logic s, output logic [3:0] o);
  assign o = s ? tp::RC[0][0 +: 4] : tp::RC[1][4 +: 4];
endmodule
