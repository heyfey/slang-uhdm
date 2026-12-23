// pkgQualVsIpsColons547: v11u547 attack PQ/g17_initial_lone
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(output logic [3:0] o);
  initial o = tp::RC[1][4 +: 4];
endmodule
