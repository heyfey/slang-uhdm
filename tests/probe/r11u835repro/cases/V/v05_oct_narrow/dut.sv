module top(input logic [3:0] t, output logic [3:0] y);
  logic [3:0] x = 8'o102;
  assign y = x ^ t;
endmodule
