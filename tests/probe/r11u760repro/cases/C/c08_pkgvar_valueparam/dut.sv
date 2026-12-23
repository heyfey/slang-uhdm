package p;
  class res #(int W=4);
    logic [W-1:0] v;
  endclass
  res#(8) pv;
endpackage
import p::*;
class env;
  int a;
endclass
module top;
  env e;
  initial e = new;
endmodule
