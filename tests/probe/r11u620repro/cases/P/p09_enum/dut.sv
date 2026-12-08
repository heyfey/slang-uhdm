package pk; typedef enum logic [1:0] {A, B, C} e_t; endpackage
module child #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module dut (input logic [1:0] a, output logic o);
  child #(.T(pk::e_t)) u (.a(pk::e_t'(a)), .o(o));
endmodule
