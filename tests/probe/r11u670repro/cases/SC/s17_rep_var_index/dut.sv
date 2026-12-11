module top(input logic [7:0] c, input logic [3:0] i, output logic e);
  assign e = {2{c}}[i];
endmodule
