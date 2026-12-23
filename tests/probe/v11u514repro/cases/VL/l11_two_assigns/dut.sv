module top(input logic a, b, c, d, output logic o, p);
  let f(x, y) = x & y;
  assign o = f(a, b);
  assign p = f(c, d);
endmodule
