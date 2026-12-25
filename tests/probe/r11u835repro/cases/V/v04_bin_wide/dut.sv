module top(input logic [15:0] t, output logic [15:0] y);
  logic [15:0] x = 4'b1010;
  assign y = x ^ t;
endmodule
