module top (input logic clk, rst, a, b, c, d);
  assume property (@(posedge clk) a |-> (##[1:2] b));
endmodule
