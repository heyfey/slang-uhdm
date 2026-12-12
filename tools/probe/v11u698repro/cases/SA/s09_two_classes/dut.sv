class shared#(type T=int); T value; endclass
class other#(type T=int); T value; endclass
class types;
  typedef int x_t;
  typedef shared#(x_t) sh_t;
  typedef other#(int) sho_t;
endclass
class pool;
  types::sh_t rq;
  types::sho_t rb;
endclass
module top; initial begin pool p = new; end endmodule
