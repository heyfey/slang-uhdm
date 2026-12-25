package pkg;
  const int value = 3;
endpackage
import pkg::*;
module top(output logic [3:0] out);
  assign out = value;
endmodule
