module top(input logic [3:0] a, b, output logic [3:0] o);
  let f(x, y) = x - y;
  assign o = f(.y(a), .x(b));
endmodule
