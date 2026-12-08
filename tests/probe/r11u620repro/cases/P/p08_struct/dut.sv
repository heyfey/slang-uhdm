package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; endpackage
module child #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module dut (input logic [2:0] a, output logic o);
  child #(.T(pk::s_t)) u (.a(a), .o(o));
endmodule
