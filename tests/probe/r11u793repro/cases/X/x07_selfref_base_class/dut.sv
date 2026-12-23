package up;
  class q #(type T=int);
    q#(T) next;
  endclass
  class d #(type T=int) extends q#(T);
  endclass
endpackage
module top;
  import up::*;
  d#(int) x;
  initial x = new;
endmodule
