module top(input logic a, input logic [3:0] v, output logic b);
  parameter P = 'h2;
  foo u1(.x({P{a}}));
endmodule
