module leaf #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module dut #(parameter int W = 4, parameter type T = logic [W-1:0]) (input T a, output logic o);
  leaf #(.T(T)) u0 (.a(a), .o(o));
endmodule
