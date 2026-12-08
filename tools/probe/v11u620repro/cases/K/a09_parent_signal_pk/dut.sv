package pk;
  typedef int x_t;
  typedef shortint y_t;
endpackage

module child #(parameter type T = logic) (input T a, output T o);
  assign o = a;
endmodule
module top(input int a, output int o);
  pk::x_t s;
  assign s = a;
  child #(.T(pk::x_t)) u(.a(s), .o(o));
endmodule
