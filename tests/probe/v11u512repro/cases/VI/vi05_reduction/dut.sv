module top(input logic [3:0] a, b, output logic y);
  assign y = &a <-> |b;
endmodule
