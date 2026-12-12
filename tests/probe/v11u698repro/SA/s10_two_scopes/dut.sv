class shared#(type T=int); T value; endclass
class types;
  typedef int x_t;
  typedef shared#(x_t) sh_t;
endclass
class types2;
  typedef shared#(int) shb_t;
endclass
class pool;
  types::sh_t rq;
  types2::shb_t rb;
endclass
module top; initial begin pool p = new; end endmodule
