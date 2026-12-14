package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s2_t;
endpackage
module c #(parameter type T = pk::s_t, parameter T X = '{a: 1, b: 2}) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o, p);
  c #(.T(pk::s2_t)) u (.o(o));
  c u2 (.o(p));
endmodule
