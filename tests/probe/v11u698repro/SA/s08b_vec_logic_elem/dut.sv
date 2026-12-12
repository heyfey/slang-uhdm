class shared#(type T=int); T value; endclass
class types;
  typedef logic e_t;
  typedef logic [3:0] x_t;
  typedef shared#(x_t) sh_t;
endclass
class pool;
  types::sh_t rq;
endclass
module top; initial begin pool p = new; end endmodule
