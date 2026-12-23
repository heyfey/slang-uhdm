package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage

module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  T q;
  assign r = i;
  assign q = r;
  assign o = ^q;
endmodule

module dut (input logic [3:0] i, output logic [2:0] o);
  kid #(.T(pk::s_t)) u0 (.i(i), .o(o[0]));
  assign o[2:1] = 0;
endmodule
