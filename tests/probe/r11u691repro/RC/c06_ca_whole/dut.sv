module leaf #(parameter type T = logic) (input T a, output T o);
  assign o = ~a;
endmodule
module dut #(parameter int W = 4, parameter type T = logic [W-1:0]) (input T a, output T o1, output T o2);
  leaf #(.T(T)) u0 (.a(a), .o(o1));
  leaf #(.T(T)) u1 (.a(a), .o(o2));
endmodule
