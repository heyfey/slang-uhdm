package p;
  class sh; int v; endclass
  typedef sh s_t;
  class po;
    typedef p::s_t a_t;
    a_t m;
  endclass
endpackage
module top; import p::*; po h; endmodule
