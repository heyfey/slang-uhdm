module top(input logic [3:0] a, b, input logic [2:0] i, output logic y);
  assign y = {a, b}[i];
endmodule
