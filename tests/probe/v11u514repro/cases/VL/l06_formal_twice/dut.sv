module top(input logic [3:0] a, output logic [3:0] o);
  let f(x) = x + x;
  assign o = f(a);
endmodule
