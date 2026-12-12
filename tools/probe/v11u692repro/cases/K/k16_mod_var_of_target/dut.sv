class sh; int v; endclass
class ty;
  typedef sh s_t;
endclass
class po;
  typedef ty::s_t a_t;
  a_t m;
endclass
module top; po h; ty::s_t y; endmodule
