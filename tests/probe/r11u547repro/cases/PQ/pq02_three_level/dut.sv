// § pkgQualVsIpsColons547: two element selects then an indexed part select
package tp;
  parameter logic [1:0][3:0][7:0] RC = 64'h0123_4567_89ab_cdef;
endpackage
module dut(output logic [3:0] o);
  assign o = tp::RC[1][2][4 +: 4];
endmodule
