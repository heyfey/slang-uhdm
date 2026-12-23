module m(input logic [7:0] c, output logic [3:0] e);
  assign e = {2{c}}[11:8];
endmodule
module top(input logic [7:0] c, output logic [3:0] e1, e2);
  m u1(c, e1);
  m u2(c, e2);
endmodule
