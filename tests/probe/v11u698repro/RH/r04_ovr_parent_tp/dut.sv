module leaf #(parameter type T = logic) (input T a, output T o);
  assign o = ~a;
endmodule
module mid #(parameter type T = logic) (input T a, output T o);
  leaf #(.T(T)) l (.a(a), .o(o));
endmodule
module src #(parameter int W = 4, parameter type T = logic [W-1:0]) (input T a, output T o0, output T o1);
  mid #(.T(T)) u0 (.a(a), .o(o0));
  mid #(.T(T)) u1 (.a(a), .o(o1));
endmodule
module dut #(parameter type D = logic [7:0]) (input D a, output D o0, output D o1);
  src #(.W(8), .T(D)) s (.a(a), .o0(o0), .o1(o1));
endmodule
module top (input logic [7:0] a, output logic [7:0] o0, output logic [7:0] o1);
  dut d (.a(a), .o0(o0), .o1(o1));
endmodule
