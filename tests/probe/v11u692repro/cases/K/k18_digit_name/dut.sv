class sh; int v; endclass
class ty;
  typedef sh s_t;
endclass
class t9;
  typedef ty::s_t a_t;
  a_t m;
endclass
module top; t9 h; endmodule
