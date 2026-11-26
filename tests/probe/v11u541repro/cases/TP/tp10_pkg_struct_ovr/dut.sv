package pk;
  typedef struct packed { logic [2:0] a; logic b; } s_t;
endpackage
module leaf #(parameter int N = 2, parameter type T = logic) (input T [N-1:0] i, output T o);
  assign o = i[N-1];
endmodule
module dut (input logic [11:0] i, output logic [3:0] o);
  leaf #(.N(3), .T(pk::s_t)) u (.i(i), .o(o));
endmodule
