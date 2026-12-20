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
module sub;
  import gp::*;
  class env;
    int a;
  endclass
  env e;
  initial e = new;
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    sub s();
  end
endmodule
