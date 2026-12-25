module top(input logic [15:0] t, output logic [15:0] y);
  logic [3:0] x = 'o102;
  assign y = x ^ t;
endmodule
