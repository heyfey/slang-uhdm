module top (input logic clk, rst, a, b, c, d);
  assert property (@(posedge clk) disable iff (rst) a |-> (##[1:2] b));
endmodule
