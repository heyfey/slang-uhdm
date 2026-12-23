module leaf #(parameter type T = logic) (input T a, output T o);
  assign o = ~a;
endmodule
module dut #(parameter int W = 4, parameter type T = logic [W-1:0]) (input T a, output T o);
  leaf #(.T(T)) u0 (.a(a), .o(o));
endmodule
