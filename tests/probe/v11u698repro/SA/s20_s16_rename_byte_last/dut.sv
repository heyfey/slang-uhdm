class shared#(type T=int); T value; endclass
class types;
  typedef int x_t;
  typedef shared#(x_t) shx_t;
  typedef shared#(byte) shz_t;
endclass
class pool;
  types::shx_t a;
  types::shz_t f;
endclass
module top; initial begin pool p = new; end endmodule
