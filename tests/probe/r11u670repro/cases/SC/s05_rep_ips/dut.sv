module top(input logic [7:0] c, output logic [3:0] e);
  assign e = {2{c}}[8 +: 4];
endmodule
