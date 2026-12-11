module top(input logic [3:0] c, input logic [1:0] k, input logic [2:0] i, output logic [3:0] o);
  assign o = {1{c}}[3:0];
endmodule
