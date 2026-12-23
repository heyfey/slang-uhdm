module cc(input logic [7:0] c, output logic [3:0] e);
  assign e = {2{c}}[11:8];
endmodule
module b(input logic [7:0] c, output logic [3:0] e);
  cc u(c, e);
endmodule
module a(input logic [7:0] c, output logic [3:0] e);
  b u(c, e);
endmodule
module top(input logic [7:0] c, output logic [3:0] e);
  a u(c, e);
endmodule
