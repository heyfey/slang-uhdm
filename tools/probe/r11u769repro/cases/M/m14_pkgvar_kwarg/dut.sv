package up;
  typedef logic signed [63:0] it_t;
  class q #(type T=int, type U=int);
  endclass
  q#(int) pv;
endpackage
module top;
  import up::*;
endmodule
