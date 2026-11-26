// pkgQualVsIpsColons547: v11u547 attack PQ/g14_genblock_always_comb
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(output logic [3:0] o [2]);
  for (genvar g = 0; g < 2; g++) begin : gb
    always_comb o[g] = tp::RC[g][4 +: 4];
  end
endmodule
