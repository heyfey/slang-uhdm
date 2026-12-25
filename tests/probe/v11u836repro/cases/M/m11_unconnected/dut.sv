`define I sub u(.a(a), .y());
module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic a);
  `I
endmodule
