class shared#(type T=int); T value; endclass
class types;
  typedef int x_t;
  typedef shared#(x_t) shx_t;
endclass
class types2;
  typedef shared#(int) shi_t;
endclass
class pool;
  types::shx_t a;
  types2::shi_t f;
endclass
module top; initial begin pool p = new; end endmodule
