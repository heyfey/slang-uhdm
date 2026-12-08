package pk;
  typedef struct packed { logic a; logic [1:0] b; } n_t;
  typedef struct packed { n_t [1:0] m; } s_t;
endpackage

module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule

module dut (input logic [3:0] i, output logic o);
  kid #(.T(pk::s_t)) u (.i(i), .o(o));
endmodule
