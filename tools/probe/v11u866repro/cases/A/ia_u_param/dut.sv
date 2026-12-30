module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  parameter P = 2;
  parameter bit P1 = 1'b1;
  logic x;
  logic [1:0] x2;
  foo u1[1:0](.x(P1));
endmodule
