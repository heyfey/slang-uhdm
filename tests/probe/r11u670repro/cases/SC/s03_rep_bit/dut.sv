module top(input logic [7:0] c, output logic e);
  assign e = {2{c}}[11];
endmodule
