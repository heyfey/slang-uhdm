package p;
  typedef logic [31:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module top(input p::sh_t r, output p::sh_t o);
  assign o = r;
endmodule
