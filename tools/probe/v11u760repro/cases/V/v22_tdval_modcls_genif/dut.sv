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
module sub;
  import gp::*;
  class env;
    int a;
  endclass
  env e;
  initial e = new;
endmodule
module top;
  if (1) begin : g
    sub s();
  end
endmodule
