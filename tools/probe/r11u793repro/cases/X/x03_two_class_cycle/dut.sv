package up;
  typedef class r;
  class q #(type T=int);
    r#(T) fwd;
  endclass
  class r #(type T=int);
    q#(T) back;
  endclass
endpackage
module top;
  import up::*;
  q#(int) x;
  initial x = new;
endmodule
