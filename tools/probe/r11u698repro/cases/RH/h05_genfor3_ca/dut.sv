module leaf #(parameter type T = logic) (input T a, output T o);
  assign o = ~a;
endmodule
module mid #(parameter type T = logic) (input T a, output T o);
  leaf #(.T(T)) l (.a(a), .o(o));
endmodule
module src #(parameter int W = 4, parameter type T = logic [W-1:0]) (input T a, output T o [3]);
  for (genvar k = 0; k < 3; k++) begin : g
    mid #(.T(T)) u (.a(a), .o(o[k]));
  end
endmodule
module dut (input logic [7:0] a, output logic [7:0] o [3]);
  src #(.W(8)) s (.a(a), .o(o));
endmodule
