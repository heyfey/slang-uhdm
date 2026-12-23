package pk;
  typedef int x_t;
  typedef shortint y_t;
endpackage

module child #(parameter type T = logic) (input T a, output logic o);
  T r; assign r = a; assign o = r[0];
endmodule
module top(input int a, output logic o);
  child #(.T(pk::x_t)) u(.a(a), .o(o));
endmodule
