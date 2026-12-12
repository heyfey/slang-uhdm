package p;
  class sh; int v; endclass
  class ty;
    typedef sh s_t;
  endclass
  class po;
    typedef ty::s_t a_t;
    a_t m;
  endclass
  class zz;
    typedef sh x_t;
    x_t k;
  endclass
endpackage
module top; import p::*; po h; endmodule
