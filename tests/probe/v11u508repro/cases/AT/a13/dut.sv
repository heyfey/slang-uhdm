module top(input logic clk, input logic x);
  localparam int K = 2;
  localparam int D = K + 1;
  assert property (@(posedge clk) x |-> $past(x, D));
endmodule
