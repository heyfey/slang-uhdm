class shared#(type T=int); T value; endclass
class types;
  typedef struct packed { logic [3:0] a; } x_t;
  x_t v;
endclass
module top; initial begin shared p = new; types q = new; end endmodule
