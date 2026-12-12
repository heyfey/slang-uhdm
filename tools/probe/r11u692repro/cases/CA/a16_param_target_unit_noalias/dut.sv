class sh #(type T = int); T v; endclass
class ty;
  typedef sh#(int) s_t;
endclass
class po;
  ty::s_t m;
endclass
module top; po h; endmodule
