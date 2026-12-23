// pkgQualVsIpsColons547: v11u547 attack PQ/f13_bit_select_ctl
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(output logic o);
  assign o = tp::RC[3][5];
endmodule
