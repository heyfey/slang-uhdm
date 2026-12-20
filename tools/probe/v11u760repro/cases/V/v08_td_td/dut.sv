package gp;
  typedef bit [7:0] byte_t;
  class item;
    int id;
  endclass
  class res #(type T = int, type U = int);
    T val;
  endclass
  res #(byte_t, item) pv;
endpackage
import gp::*;
class env;
  int a;
endclass
module top;
  env e;
  initial e = new;
endmodule
