module top(input logic clk, a, b, output logic q);
  let f(logic x, y) = x | y;
  always_comb q = f(a, b);
endmodule
