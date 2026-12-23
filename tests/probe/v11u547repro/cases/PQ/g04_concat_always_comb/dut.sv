// pkgQualVsIpsColons547: v11u547 attack PQ/g04_concat_always_comb
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(input logic [3:0] d, output logic [7:0] o);
  always_comb o = {tp::RC[1][0 +: 4], d};
endmodule
