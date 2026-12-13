typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module ma(input logic [63:0] r, output logic [63:0] o);
  sh_t x;
  assign x = r;
  assign o = x;
endmodule
module mb(input logic [63:0] r, output logic [63:0] o);
  sh_t y;
  assign y = r;
  assign o = y;
endmodule
module top(input logic [63:0] r, output logic [63:0] o, p);
  mb u1(r, o);
  ma u0(r, p);
endmodule
