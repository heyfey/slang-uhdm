module leaf #(parameter type T = logic) (input T i, output T o);
  assign o = ~i;
endmodule
module mid #(parameter int W = 2, parameter type T = logic [W-1:0]) (input T i, output T o);
  leaf #(.T(T)) u (.i(i), .o(o));
endmodule
module top2 #(parameter int W = 2, parameter type T = logic [W-1:0]) (input T [1:0] i, output T [1:0] o);
  mid #(.W(W), .T(T)) m0 (.i(i[0]), .o(o[0]));
  mid #(.W(W), .T(T)) m1 (.i(i[1]), .o(o[1]));
endmodule
module dut (input logic [7:0] i, output logic [7:0] o);
  top2 #(.W(4)) t (.i(i), .o(o));
endmodule
