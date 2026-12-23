class sh; int v; endclass
class ty;
  typedef sh s_t;
endclass
class Zo;
  typedef ty::s_t a_t;
  a_t m;
endclass
module top; Zo h; endmodule
