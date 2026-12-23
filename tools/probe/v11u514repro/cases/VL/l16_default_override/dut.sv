module top(input logic a, b, output logic o, p);
  let f(x, y = 1'b0) = x | y;
  assign o = f(a);
  assign p = f(a, b);
endmodule
