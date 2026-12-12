package p;
  typedef logic [31:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module sub(input logic [63:0] r, output logic [63:0] o);
  p::sh_t src;
  assign src = r;
  assign o = src;
endmodule
module top(input logic [63:0] r, output logic [63:0] o1, o2, o3);
  sub u1(r, o1);
  sub u2(r, o2);
  sub u3(r, o3);
endmodule
