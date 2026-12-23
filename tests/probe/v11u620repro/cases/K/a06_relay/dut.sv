package pk;
  typedef int x_t;
  typedef shortint y_t;
endpackage

module child #(parameter type T = logic) (input T a, output logic o);
  assign o = a[0];
endmodule
module mid #(parameter type T = logic) (input T a, output logic o);
  child #(.T(T)) c(.a(a), .o(o));
endmodule
module top(input int a, output logic o);
  mid #(.T(pk::x_t)) u(.a(a), .o(o));
endmodule
