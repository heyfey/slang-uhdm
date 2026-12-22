package up;
  class s #(type T=int);
    T v;
  endclass
  class r #(type T=int);
    s#(T) c;
  endclass
  class q #(type T=int);
    r#(T) b;
  endclass
endpackage
module top;
  import up::*;
  q#(int) x;
  initial x = new;
endmodule
