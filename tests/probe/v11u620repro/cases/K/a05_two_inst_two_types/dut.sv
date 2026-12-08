package pk;
  typedef int x_t;
  typedef shortint y_t;
endpackage

module child #(parameter type T = logic) (input T a, output logic o);
  assign o = a[0];
endmodule
module top(input int a, output logic [1:0] o);
  child #(.T(pk::x_t)) u0(.a(a), .o(o[0]));
  child #(.T(pk::y_t)) u1(.a(a), .o(o[1]));
endmodule
