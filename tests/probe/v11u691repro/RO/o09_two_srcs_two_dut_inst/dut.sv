module leaf #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module dut #(parameter int W = 4, parameter type T = logic [W-1:0]) (input T a, output logic [1:0] o);
  leaf #(.T(T)) u0 (.a(a), .o(o[0]));
  leaf #(.T(T)) u1 (.a(a), .o(o[1]));
endmodule
module top (input logic [3:0] a, input logic [5:0] b, output logic [1:0] o0, o1);
  dut x0 (.a(a), .o(o0));
  dut #(.W(6)) x1 (.a(b), .o(o1));
endmodule
