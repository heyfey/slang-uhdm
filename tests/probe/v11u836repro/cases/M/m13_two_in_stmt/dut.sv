`define I sub u1(.a(a), .y(y1)), u2(.a(a), .y(y2));
module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic a, output logic y1, y2);
  `I
endmodule
