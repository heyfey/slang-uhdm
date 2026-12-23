// pkgQualVsIpsColons547: v11u547 attack PQ/g15_genblock_concat
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(input logic [3:0] d, output logic [7:0] o [2]);
  for (genvar g = 0; g < 2; g++) begin : gb
    assign o[g] = {tp::RC[g][4 +: 4], d};
  end
endmodule
