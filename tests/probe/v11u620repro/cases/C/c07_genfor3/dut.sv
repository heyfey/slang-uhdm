package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage

module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule

module dut (input logic [3:0] i, output logic [2:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    kid #(.T(pk::d_t)) u (.i(i), .o(o[k]));
  end
endmodule
