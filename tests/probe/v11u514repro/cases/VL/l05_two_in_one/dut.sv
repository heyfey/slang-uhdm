module top(input logic a, b, c, d, output logic o);
  let f(x, y) = x & y;
  assign o = f(a, b) | f(c, d);
endmodule
