package pk;
  typedef int x_t;
  typedef shortint y_t;
endpackage

module child #(parameter type T = logic) (input T a, output T o);
  T r; assign r = a; assign o = r;
endmodule
module top(input pk::x_t a, output pk::x_t o);
  child #(.T(pk::x_t)) u(.a(a), .o(o));
endmodule
