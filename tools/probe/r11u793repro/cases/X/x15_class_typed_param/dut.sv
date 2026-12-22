package up;
  class e;
    int k;
  endclass
  class q #(type T=int);
    T v;
  endclass
endpackage
module top;
  import up::*;
  q#(e) x;
  initial x = new;
endmodule
