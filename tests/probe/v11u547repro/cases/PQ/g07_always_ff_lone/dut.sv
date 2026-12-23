// pkgQualVsIpsColons547: v11u547 attack PQ/g07_always_ff_lone
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(input logic clk, input logic [3:0] d, output logic [3:0] o);
  always_ff @(posedge clk) o <= tp::RC[1][0 +: 4];
endmodule
