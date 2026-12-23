module top(input logic [3:0] a, b, output logic [3:0] o);
  let f(x) = x << 1;
  assign o = f(a + b);
endmodule
