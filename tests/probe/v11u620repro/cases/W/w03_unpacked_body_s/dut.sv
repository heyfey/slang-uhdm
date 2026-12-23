package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage
module kid #(parameter type T = logic) (input T i, output logic o);
  T r [2];
  assign r[0] = i;
  assign r[1] = i;
  assign o = ^r[1];
endmodule

module dut (input logic [3:0] i, output logic o);
  kid #(.T(pk::s_t)) u (.i(i), .o(o));
endmodule
