module top(input logic clk, a, b, output logic q);
  let f(untyped x, y) = x & y;
  assign q = f(a, b);
endmodule
