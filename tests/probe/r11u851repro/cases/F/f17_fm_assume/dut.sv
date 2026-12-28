module top (input logic clk, rst, a, b, c, d);
  assume property (@(posedge clk) a |-> first_match(##[1:2] b));
endmodule
