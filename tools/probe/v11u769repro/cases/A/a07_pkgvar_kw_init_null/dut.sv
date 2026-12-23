package up;
  class q #(type T=int, type U=int);
  endclass
  q#(int) pv = null;
endpackage
module top;
  import up::*;
endmodule
