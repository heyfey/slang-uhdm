package pk;
  typedef struct packed { logic [1:0] x; logic y; } in_t;
  typedef struct packed { in_t a; logic b; } s_t;
endpackage
module leaf #(parameter type T = logic) (input T i, output T o);
  assign o = i;
endmodule
module dut #(parameter type PT = pk::s_t) (input logic [3:0] i, output logic [3:0] o);
  leaf #(.T(PT)) u (.i(i), .o(o));
endmodule
