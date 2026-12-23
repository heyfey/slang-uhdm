// pkgQualVsIpsColons547: v11u547 attack PQ/f01_desc_ips
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(output logic [3:0] o);
  assign o = tp::RC[2][11 -: 4];
endmodule
