package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module c #(parameter type T = logic, parameter T X = '0) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  localparam pk::s_t V = '{a: 1'b1, b: 1'b0};
  c #(.T(pk::s_t), .X(V)) u (.o);
endmodule
