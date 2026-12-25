`define I (* k = "v" *) sub u(.a(a), .y(y));
module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic a, output logic y);
  `I
endmodule
