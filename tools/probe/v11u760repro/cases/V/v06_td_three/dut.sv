package gp;
  typedef bit [7:0] byte_t;
  class item;
    int id;
  endclass
  class res #(type T = int, int W = 4, int D = 2);
    T val;
  endclass
  res #(byte_t, 8, 2) pv;
endpackage
import gp::*;
class env;
  int a;
endclass
module top;
  env e;
  initial e = new;
endmodule
