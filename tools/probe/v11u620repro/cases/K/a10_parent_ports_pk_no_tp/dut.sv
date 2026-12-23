package pk;
  typedef int x_t;
  typedef shortint y_t;
endpackage

module child (input int a, output int o);
  assign o = a;
endmodule
module top(input pk::x_t a, output pk::x_t o);
  child u(.a(a), .o(o));
endmodule
