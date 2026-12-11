module top(input logic [3:0] b, c, output logic [3:0] e);
  assign e = {2{b, c}}[11:8];
endmodule
