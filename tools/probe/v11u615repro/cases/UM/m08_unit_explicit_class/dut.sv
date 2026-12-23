package pk;
  typedef logic [5:0] q_t;
  class K; int x; endclass
endpackage
import pk::K;
module child #(parameter type T = K) ();
  T h;
endmodule
module top;
  child c ();
endmodule
