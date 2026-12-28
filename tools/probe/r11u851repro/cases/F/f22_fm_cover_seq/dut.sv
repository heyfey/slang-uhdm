module top (input logic clk, rst, a, b, c, d);
  cover sequence (@(posedge clk) first_match(a ##[1:2] b));
endmodule
