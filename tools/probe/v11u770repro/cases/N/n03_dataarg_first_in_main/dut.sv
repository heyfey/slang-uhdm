package p;
  class res #(type T=int);
    T v;
  endclass
  typedef res#(int) first_t;
  class comp;
    extern function new();
  endclass
`include "spec.svh"
endpackage
import p::*;
class env;
  int a;
endclass
module top;
  env e;
  initial e = new;
endmodule
