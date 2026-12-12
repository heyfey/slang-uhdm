module leaf #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module mid #(parameter type T = logic) (input T a, output logic o);
  leaf #(.T(T)) l (.a(a), .o(o));
endmodule
module src #(parameter int W = 4, parameter type T = logic [W-1:0]) (input T a, output logic o0, output logic o1);
  mid #(.T(T)) u0 (.a(a), .o(o0));
  mid #(.T(T)) u1 (.a(a), .o(o1));
endmodule
module dut (input logic [7:0] a, output logic o0, output logic o1);
  src #(.W(8)) s (.a(a), .o0(o0), .o1(o1));
endmodule
