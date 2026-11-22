package p;
  localparam int K = 2;
  localparam int D = K + 1;
endpackage
module top(input logic clk, input logic x);
  assert property (@(posedge clk) x |-> $past(x, p::D));
endmodule
