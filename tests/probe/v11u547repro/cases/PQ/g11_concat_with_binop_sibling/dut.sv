// pkgQualVsIpsColons547: v11u547 attack PQ/g11_concat_with_binop_sibling
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(input logic [3:0] d, output logic [7:0] o);
  assign o = {tp::RC[1][0 +: 4], d + 4'd1};
endmodule
