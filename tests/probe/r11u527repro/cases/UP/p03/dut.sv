localparam
  A = 1,
  K = 6;
module c(input b); endmodule
module top(input [3:0] o); c u(.b((o != K))); endmodule
