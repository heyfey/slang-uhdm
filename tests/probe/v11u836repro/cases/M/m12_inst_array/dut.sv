`define I sub u[1:0] (.a(a), .y(y));
module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic [1:0] a, output logic [1:0] y);
  `I
endmodule
