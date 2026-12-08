package pk; typedef logic [3:0] d_t; typedef logic [2:0] e_t; endpackage

module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule

module dut (input logic [3:0] i, output logic [2:0] o);
  kid #(.T(pk::d_t)) u0 (.i(i), .o(o[0]));
  kid #(.T(pk::e_t)) u1 (.i(i), .o(o[1]));
  assign o[2] = 0;
endmodule
