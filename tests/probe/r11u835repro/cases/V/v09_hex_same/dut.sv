module top(input logic [7:0] t, output logic [7:0] y);
  logic [7:0] x = 8'h42;
  assign y = x ^ t;
endmodule
