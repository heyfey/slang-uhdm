module bar(input logic x, output logic y);
  assign y = x;
endmodule
module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  foo u1(.x(c), .y(b));
  bar k1(.x(a), .y(b));
endmodule
