package pk; typedef logic [3:0] a_t; typedef a_t b_t; typedef b_t c_t; endpackage
module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule

module dut (input logic [3:0] i, output logic o);
  kid #(.T(pk::c_t)) u (.i(i), .o(o));
endmodule
