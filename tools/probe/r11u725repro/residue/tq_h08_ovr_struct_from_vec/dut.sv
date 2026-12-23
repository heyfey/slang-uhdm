package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module c #(parameter type T = logic [7:0], parameter T X = 8'h12) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  c #(.T(pk::s_t)) u (.o);
endmodule
