package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module c #(parameter type T = pk::s_t, parameter T X = '0) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  c #(.T(logic [3:0]), .X(4'h5)) u (.o);
endmodule
