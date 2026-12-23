class item; int v; endclass
class types;
  typedef item q_t[$];
  q_t q;
endclass
module top; initial begin types p = new; end endmodule
