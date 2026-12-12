module leaf #(parameter type T = logic) (input T a, output T o);
  assign o = ~a;
endmodule
module mid #(parameter type T = logic) (input T a, output T o);
  leaf #(.T(T)) l (.a(a), .o(o));
endmodule
module src #(parameter int W = 4, parameter type T = logic [W-1:0]) (input T a, output T o0, output T o1);
  for (genvar i = 0; i < 2; i++) begin : g
    T t;
    mid #(.T(T)) u (.a(a), .o(t));
  end
  assign o0 = g[0].t;
  assign o1 = g[1].t;
endmodule
module dut (input logic [7:0] a, output logic [7:0] o0, output logic [7:0] o1);
  src #(.W(8), .T(logic [7:0])) s (.a(a), .o0(o0), .o1(o1));
endmodule
