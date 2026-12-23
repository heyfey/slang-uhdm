class shared#(type T=int); T value; endclass
class types;
  typedef int x_t[$];
  shared#(x_t) h;
endclass
module top; initial begin types p = new; end endmodule
