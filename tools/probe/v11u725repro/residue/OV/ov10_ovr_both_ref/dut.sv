package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s2_t;
endpackage
module c #(parameter type T = pk::s_t, parameter T X = '{a: 1, b: 2}) (output logic o);
  assign o = ^X;
endmodule
module dut #(parameter pk::s2_t V = '{a: 1, b: 2}) (output logic o);
  c #(.T(pk::s2_t), .X(V)) u (.o(o));
endmodule
