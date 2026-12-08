package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage

module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule

module dut (input logic [3:0] i, output logic o);
  typedef pk::s_t m_t;
  typedef m_t n_t;
  kid #(.T(n_t)) u (.i(i), .o(o));
endmodule
