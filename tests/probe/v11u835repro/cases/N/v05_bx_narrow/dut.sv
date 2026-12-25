module top(input logic [15:0] t, output logic [15:0] y);
  logic [3:0] x = 8'bx100_0010;
  assign y = x ^ t;
endmodule
