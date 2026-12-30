module top(input logic a, output logic b);
  parameter [96:0] P = 97'd6;
  foo u1(.x(P));
endmodule
