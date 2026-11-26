// pkgQualVsIpsColons547: v11u547 attack PQ/g19_sub_inst_lone
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module sub(output logic [3:0] o);
  assign o = tp::RC[2][4 +: 4];
endmodule
module dut(output logic [3:0] o0, output logic [3:0] o1);
  sub u0 (.o(o0));
  sub u1 (.o(o1));
endmodule
