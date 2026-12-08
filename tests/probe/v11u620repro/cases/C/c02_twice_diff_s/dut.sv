package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef struct packed { logic [2:0] q; } t_t; endpackage

module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule

module dut (input logic [3:0] i, output logic [2:0] o);
  kid #(.T(pk::s_t)) u0 (.i(i), .o(o[0]));
  kid #(.T(pk::t_t)) u1 (.i(i), .o(o[1]));
  assign o[2] = 0;
endmodule
