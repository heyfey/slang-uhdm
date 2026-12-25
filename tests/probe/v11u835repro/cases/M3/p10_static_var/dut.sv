module top(input logic [15:0] t, output logic [15:0] y);
  static logic [3:0] x = 8'h42;
  assign y = x ^ t;
endmodule
