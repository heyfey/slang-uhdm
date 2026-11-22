module top(input logic [1:0] a, b, c, output logic [3:0] y);
  always_comb y = {a, b, c}[4:1];
endmodule
