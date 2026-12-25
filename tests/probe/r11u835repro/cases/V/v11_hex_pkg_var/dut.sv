package pkg;
  logic [3:0] x = 8'h42;
endpackage
module top(input logic [3:0] t, output logic [3:0] y);
  assign y = pkg::x ^ t;
endmodule
