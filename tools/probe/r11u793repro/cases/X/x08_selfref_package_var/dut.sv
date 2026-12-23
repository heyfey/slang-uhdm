package up;
  class q #(type T=int, type U=int);
    q#(T, U) next;
  endclass
  q#(int) pv;
endpackage
module top;
  import up::*;
  initial pv = new;
endmodule
