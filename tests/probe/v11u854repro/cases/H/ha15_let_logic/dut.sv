module top(input logic clk, a, b, output logic q);
  let f(logic x, y) = x & y;
  assign q = f(a, b);
endmodule
