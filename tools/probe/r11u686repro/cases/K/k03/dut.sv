module leaf #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module dut #(parameter int W = 4) (input logic [W-1:0] a, output logic o);
  typedef logic [W-1:0] w_t;
  leaf #(.T(w_t)) u0 (.a(a), .o(o));
endmodule
