package p;
  class sh; int v; endclass
  class ty;
    typedef sh s_t;
  endclass
  typedef ty::s_t pk_t;
  class po;
    typedef ty::s_t a_t;
    a_t m;
  endclass
endpackage
module top; import p::*; po h; pk_t g; endmodule
