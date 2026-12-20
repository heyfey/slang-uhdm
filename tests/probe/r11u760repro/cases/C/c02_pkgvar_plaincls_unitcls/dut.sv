package p;
  class res;
    int v;
  endclass
  res pv;
endpackage
import p::*;
class env;
  int a;
endclass
module top;
  env e;
  initial e = new;
endmodule
