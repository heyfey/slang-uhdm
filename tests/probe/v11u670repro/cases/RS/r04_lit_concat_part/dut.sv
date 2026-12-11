module top(input logic [3:0] c, input logic [1:0] k, input logic [2:0] i, output logic [3:0] o);
  assign o = {2{c[1:0], k}}[5:2];
endmodule
