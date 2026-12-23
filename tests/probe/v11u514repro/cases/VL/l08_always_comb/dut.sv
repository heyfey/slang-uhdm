module top(input logic a, b, output logic o);
  let f(x, y) = x ^ y;
  always_comb o = f(a, b);
endmodule
