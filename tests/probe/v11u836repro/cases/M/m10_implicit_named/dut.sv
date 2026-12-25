`define I sub u(.a, .y);
module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic a, output logic y);
  `I
endmodule
