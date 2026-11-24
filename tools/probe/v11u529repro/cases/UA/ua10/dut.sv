module top(input logic a, output logic c1, output logic c2, output logic [1:0] c3,
           output logic c4, output logic c5, output logic c6);
  assign c1 = ('shFFFFFFFF == -1) & a;
  assign c2 = !('shFFFFFFFF < 0);
  assign c3 = ('shFFFFFFFF == -1) + 1'b1;
  always_comb c4 = ('shFFFFFFFF == -1);
  assign c5 = ('shFFFFFFFF === -1);
  assign c6 = ('hFFFFFFFF == -1);
endmodule
