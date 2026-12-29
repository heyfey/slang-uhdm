module top(input logic a, b, output logic z);
  let f(untyped x, y) = x & y;
  assign z = f(a, b);
endmodule
