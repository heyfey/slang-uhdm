module leaf #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module mid #(parameter int W = 4, parameter type T = logic [W-1:0]) (input T a, output logic o1, output logic o2);
  leaf #(.T(T)) u0 (.a(a), .o(o1));
  leaf #(.T(T)) u1 (.a(a), .o(o2));
endmodule
module dut (input logic [7:0] a, output logic o1, output logic o2);
  mid #(.W(8), .T(logic [7:0])) m (.a(a), .o1(o1), .o2(o2));
endmodule
