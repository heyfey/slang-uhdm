package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module c #(parameter type T = pk::s_t, parameter T X = '0) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  c #(.T(logic [7:0])) u (.o);
endmodule
