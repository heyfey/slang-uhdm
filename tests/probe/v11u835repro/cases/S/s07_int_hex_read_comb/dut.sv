module top(input logic [15:0] t, output logic [3:0] y);
  int x = 8'h3;
  always_comb y = x;
endmodule
