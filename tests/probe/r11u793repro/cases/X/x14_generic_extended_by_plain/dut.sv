package up;
  class q #(type T=int);
    T v;
  endclass
  class d extends q#(int);
    int w;
  endclass
endpackage
module top;
  import up::*;
  d x;
  q#(int) y;
  initial x = new;
endmodule
