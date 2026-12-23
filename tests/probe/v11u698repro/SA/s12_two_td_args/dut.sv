class shared#(type T=int); T value; endclass
class types;
  typedef int x_t;
  typedef byte y_t;
  typedef shared#(x_t) sh_t;
  typedef shared#(y_t) shy_t;
endclass
class pool;
  types::sh_t rq;
  types::shy_t rb;
endclass
module top; initial begin pool p = new; end endmodule
