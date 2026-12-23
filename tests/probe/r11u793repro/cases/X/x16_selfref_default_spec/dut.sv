package up;
  class q #(type T=int, type U=int);
    q#(T, U) next;
  endclass
endpackage
module top;
  import up::*;
  q x;
  initial x = new;
endmodule
