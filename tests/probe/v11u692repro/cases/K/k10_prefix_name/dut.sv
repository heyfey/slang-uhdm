class sh; int v; endclass
class ty;
  typedef sh s_t;
endclass
class t;
  typedef ty::s_t a_t;
  a_t m;
endclass
module top; t h; endmodule
