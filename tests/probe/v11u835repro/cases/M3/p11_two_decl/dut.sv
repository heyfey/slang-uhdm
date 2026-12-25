module top(input logic [15:0] t, output logic [15:0] y);
  logic [3:0] w = 8'h41, x = 8'h42;
  assign y = x ^ w ^ t;
endmodule
