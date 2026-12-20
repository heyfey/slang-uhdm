package gp;
  typedef bit [7:0] byte_t;
  class item;
    int id;
  endclass
  class res #(int W = 4, type T = int);
    T val;
  endclass
  res #(8, byte_t) pv;
endpackage
import gp::*;
class env;
  int a;
endclass
module top;
  env e;
  initial e = new;
endmodule
