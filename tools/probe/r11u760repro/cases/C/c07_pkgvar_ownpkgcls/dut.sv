package p;
  class res #(type T=int);
    T v;
  endclass
  res#(int) pv;
  class env;
    int a;
  endclass
endpackage
module top;
  p::env e;
  initial e = new;
endmodule
