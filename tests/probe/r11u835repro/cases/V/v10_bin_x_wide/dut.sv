module top(input logic [7:0] t, output logic [7:0] y);
  logic [7:0] x = 2'bx1;
  assign y = x ^ t;
endmodule
