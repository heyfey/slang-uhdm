package gp;
  typedef bit [7:0] byte_t;
  class item;
    int id;
  endclass
  class res #(int A = 1, int W = 4);
    int val;
  endclass
  res #(3, 8) pv;
endpackage
import gp::*;
class env;
  int a;
endclass
module top;
  env e;
  initial e = new;
endmodule
