typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module mc(input logic [63:0] r, output logic [63:0] o);
  sh_t z;
  assign z = r;
  assign o = z;
endmodule
module ma(input logic [63:0] r, output logic [63:0] o);
  mc u2(r, o);
endmodule
module mb(input logic [63:0] r, output logic [63:0] o);
  sh_t y;
  assign y = r;
  assign o = y;
endmodule
module top(input logic [63:0] r, output logic [63:0] o, p);
  ma u0(r, p);
  mb u1(r, o);
endmodule
