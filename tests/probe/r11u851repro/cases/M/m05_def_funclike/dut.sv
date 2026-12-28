`define MK(n) \
  `define ADD(x) (x + n)
module top(input logic [3:0] a, output logic [3:0] arm);
`MK(1)
  assign arm = `ADD(a);
endmodule
