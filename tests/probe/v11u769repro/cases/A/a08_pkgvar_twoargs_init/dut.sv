package up;
  typedef logic signed [63:0] it_t;
  class q #(type T=int, type U=int);
  endclass
  q#(it_t, int) pv = new;
endpackage
module top;
  import up::*;
endmodule
