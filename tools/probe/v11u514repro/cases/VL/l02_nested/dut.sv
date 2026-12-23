module top(input logic [3:0] a, output logic [3:0] o);
  let g(x) = x + 4'd1;
  let f(y) = g(y) ^ 4'd2;
  assign o = f(a);
endmodule
