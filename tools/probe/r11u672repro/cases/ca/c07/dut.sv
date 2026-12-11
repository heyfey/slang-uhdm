package p;
  class sh; int v; endclass
  class ty;
    typedef sh s_t;
  endclass
  class po;
    typedef ty::s_t a_t;
    typedef ty::s_t b_t;
    a_t m;
    b_t n;
  endclass
endpackage
module top; import p::*; po h; endmodule
