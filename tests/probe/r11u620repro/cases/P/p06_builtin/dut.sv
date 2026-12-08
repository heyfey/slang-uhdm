module child #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module dut (input logic [2:0] a, output logic o);
  child #(.T(logic [2:0])) u (.a(a), .o(o));
endmodule
