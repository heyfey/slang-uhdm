package gp;
  typedef bit [7:0] byte_t;
  class item;
    int id;
  endclass
  class res #(type T = int, int W = 4);
    T val;
  endclass
  res #(int) pv;
endpackage
package up;
  import gp::*;
  class user;
    int a;
  endclass
endpackage
module sub;
  import gp::*;
  int k;
endmodule
module top;
  up::user u;
  sub s();
  initial u = new;
endmodule
