package up;
  class r #(type T=int);
    T v;
  endclass
  class q #(type T=int, type U=int);
    r#(T) next;
  endclass
endpackage
module top;
  import up::*;
  q#(int) x;
  initial x = new;
endmodule
