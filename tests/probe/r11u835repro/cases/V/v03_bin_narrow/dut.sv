module top(input logic [3:0] t, output logic [3:0] y);
  logic [3:0] x = 8'b01000010;
  assign y = x ^ t;
endmodule
