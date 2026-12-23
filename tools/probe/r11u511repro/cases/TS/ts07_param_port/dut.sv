// § unionTaggedTs511
module sub #(parameter type T = logic) (input T i);
endmodule
module top();
  typedef union tagged packed { logic [3:0] a; logic [3:0] b; } u_t;
  u_t t;
  sub #(.T(u_t)) s1(.i(t));
endmodule
