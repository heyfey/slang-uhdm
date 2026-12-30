module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  parameter P = 2;
  foo u1(b, 1 + 2);
endmodule
