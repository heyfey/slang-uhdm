module m #(parameter W = 4, B = 3, type T = logic [W-1:0]) (input T a, output T o);
  assign o = a + B;
endmodule
module dut (input logic [7:0] a, output logic [7:0] o);
  m #(.W(8), .T(logic [7:0])) u (.a(a), .o(o));
endmodule
