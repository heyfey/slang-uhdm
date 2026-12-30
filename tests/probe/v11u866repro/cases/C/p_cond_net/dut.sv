module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  parameter P = 2;
  parameter [3:0] PV = 4'd5;
  foo u1(.x(a ? c : 1'b0));
endmodule
