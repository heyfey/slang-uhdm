class base;
  typedef int b_t;
endclass
class derived extends base;
  typedef logic [3:0] q_t[$];
  q_t q;
endclass
module top; initial begin derived p = new; end endmodule
