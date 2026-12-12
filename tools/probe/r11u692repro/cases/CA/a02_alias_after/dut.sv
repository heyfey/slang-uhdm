package p;
  class sh; int v; endclass
  class ty;
    typedef sh s_t;
  endclass
  class zo;
    typedef ty::s_t a_t;
    a_t m;
  endclass
endpackage
module top; import p::*; zo h; endmodule
