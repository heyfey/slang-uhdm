package p;
  class sh #(type T = int); T v; endclass
  class ty;
    typedef sh#(int) s_t;
  endclass
  class po;
    typedef ty::s_t a_t;
    a_t m;
  endclass
endpackage
module top; import p::*; po h; endmodule
