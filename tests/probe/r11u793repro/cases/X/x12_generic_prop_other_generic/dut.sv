package up;
  class r #(type T=int);
    T v;
  endclass
  class q #(type T=int, type U=int);
    r#(U) a;
    r#(T) b;
  endclass
endpackage
module top;
  import up::*;
  q#(int, bit) x;
  initial x = new;
endmodule
