module leaf #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module dut #(parameter type T = logic [3:0]) (input T a, output logic o1, output logic o2);
  leaf #(.T(T)) u0 (.a(a), .o(o1));
  leaf #(.T(T)) u1 (.a(a), .o(o2));
endmodule
