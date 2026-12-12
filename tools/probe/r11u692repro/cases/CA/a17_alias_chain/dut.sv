package p;
  class sh; int v; endclass
  class ty;
    typedef sh s_t;
  endclass
  class pm;
    typedef ty::s_t a_t;
  endclass
  class pa;
    typedef pm::a_t c_t;
    c_t m;
  endclass
endpackage
module top; import p::*; pa h; endmodule
