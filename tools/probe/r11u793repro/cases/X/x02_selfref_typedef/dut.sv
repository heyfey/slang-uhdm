package up;
  class q #(type T=int, type U=int);
    typedef q#(T, U) self_t;
    self_t next;
  endclass
endpackage
module top;
  import up::*;
  q#(int) x;
  initial x = new;
endmodule
