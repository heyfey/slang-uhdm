class shared#(type T=int); T value; endclass
class pair#(type A=int, type B=byte); A first; B second; endclass
class types;
  typedef int x_t;
  typedef struct packed { logic [3:0] a; logic b; } s_t;
  typedef shared#(x_t) shx_t;
  typedef shared#(x_t) shx2_t;
endclass
class pool;
  types::shx_t a;
  types::shx2_t b;
endclass
module top; initial begin pool p = new; end endmodule
