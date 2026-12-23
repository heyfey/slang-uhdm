package pk; typedef logic [2:0] w_t; endpackage
module child #(parameter type T = logic) (input T a [2], output logic o);
  assign o = ^a[0];
endmodule
module dut (input logic [2:0] a [2], output logic o);
  child #(.T(pk::w_t)) u (.a(a), .o(o));
endmodule
