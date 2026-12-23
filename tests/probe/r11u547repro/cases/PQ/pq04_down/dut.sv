// § pkgQualVsIpsColons547: a descending indexed part select in an always_comb
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(output logic [1:0] o);
  always_comb o = tp::RC[0][15 -: 2];
endmodule
