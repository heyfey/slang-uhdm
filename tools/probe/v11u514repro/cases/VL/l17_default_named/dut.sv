module top(input logic a, b, output logic o);
  let f(x, y = 1'b1) = x & y;
  assign o = f(.x(a));
endmodule
