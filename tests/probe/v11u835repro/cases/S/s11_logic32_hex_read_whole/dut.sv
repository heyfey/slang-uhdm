module top(input logic [15:0] t, output logic [3:0] y);
  logic [31:0] x = 8'h3;
  assign y = x;
endmodule
