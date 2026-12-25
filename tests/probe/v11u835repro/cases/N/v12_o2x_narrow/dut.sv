module top(input logic [15:0] t, output logic [15:0] y);
  logic [3:0] x = 9'o2x2;
  assign y = x ^ t;
endmodule
