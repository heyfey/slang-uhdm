module top(input logic [7:0] c, output logic [3:0] e);
  always_comb e = {2{c}}[11:8];
endmodule
