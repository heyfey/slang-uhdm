class C; typedef logic [2:0] w_t; endclass
module child #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module dut (input logic [2:0] a, output logic o);
  child #(.T(C::w_t)) u (.a(a), .o(o));
endmodule
