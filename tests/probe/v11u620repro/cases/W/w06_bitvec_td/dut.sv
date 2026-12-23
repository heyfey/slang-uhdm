package pk; typedef bit [3:0] b_t; endpackage
module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule

module dut (input logic [3:0] i, output logic o);
  kid #(.T(pk::b_t)) u (.i(i), .o(o));
endmodule
