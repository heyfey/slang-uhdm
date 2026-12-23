package up;
  class q #(type T=int, type U=int);
    q#(int, T) next;
  endclass
endpackage
module top;
  import up::*;
  q#(int) x;
  initial x = new;
endmodule
