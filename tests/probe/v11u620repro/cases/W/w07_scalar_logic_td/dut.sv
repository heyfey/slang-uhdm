package pk; typedef logic l_t; endpackage
module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = r;
endmodule

module dut (input logic [3:0] i, output logic o);
  kid #(.T(pk::l_t)) u (.i(i[0]), .o(o));
endmodule
