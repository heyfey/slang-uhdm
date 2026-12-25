module top(input logic [15:0] t, output logic [15:0] y);
  logic [11:0] x = 8'h2z;
  assign y = x ^ t;
endmodule
