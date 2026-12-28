`define MK(p, q) \
  `define DP (p) \
  `define DQ (q)
module top(output logic [3:0] arm, output logic [3:0] arm2);
`MK(3, 5)
  assign arm = `DP;
  assign arm2 = `DQ;
endmodule
