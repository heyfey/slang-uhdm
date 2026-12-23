package p;
  class sh #(type T = int); T v; endclass
  class ty;
    typedef sh#(int) s_t;
  endclass
  class po;
    ty::s_t m;
  endclass
endpackage
module top; import p::*; po h; endmodule
