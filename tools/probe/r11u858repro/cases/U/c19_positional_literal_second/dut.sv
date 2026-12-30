module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  foo u1(a & c, 1'b1, v[3]);
endmodule
