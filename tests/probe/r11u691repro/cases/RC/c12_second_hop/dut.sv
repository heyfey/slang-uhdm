module leaf #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module mid #(parameter type T = logic) (input T a, output logic o);
  leaf #(.T(T)) l (.a(a), .o(o));
endmodule
module dut #(parameter int W = 4, parameter type T = logic [W-1:0]) (input T a, output logic o1, output logic o2);
  mid #(.T(T)) u0 (.a(a), .o(o1));
  mid #(.T(T)) u1 (.a(a), .o(o2));
endmodule
