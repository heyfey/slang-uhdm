// pkgQualVsIpsColons547: v11u547 attack PQ/f11_single_level
package tp;
  parameter logic [15:0] W = 16'habcd;
endpackage
module dut(output logic [3:0] o);
  assign o = tp::W[4 +: 4];
endmodule
