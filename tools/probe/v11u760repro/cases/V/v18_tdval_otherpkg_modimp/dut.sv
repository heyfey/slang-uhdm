package gp;
  typedef bit [7:0] byte_t;
  class item;
    int id;
  endclass
  class res #(type T = int, int W = 4);
    T val;
  endclass
  res #(byte_t, 8) pv;
endpackage
package up;
  import gp::*;
  class user;
    int a;
  endclass
endpackage
module top;
  import gp::*;
  up::user u;
  initial u = new;
endmodule
