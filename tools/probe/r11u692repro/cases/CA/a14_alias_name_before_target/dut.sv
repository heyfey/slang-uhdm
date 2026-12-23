package p;
  class sh; int v; endclass
  class ty;
    typedef sh s_t;
    typedef s_t a_t;
  endclass
  class po;
    ty::a_t m;
  endclass
endpackage
module top; import p::*; po h; endmodule
