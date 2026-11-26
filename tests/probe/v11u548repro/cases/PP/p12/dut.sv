module m #(parameter int W = 2, type T = logic [W-1:0]) (input T a, output T o);
  assign o = a;
endmodule
module dut (input logic [7:0] a, output logic [7:0] o);
  m #(8, logic [7:0]) u (.a(a), .o(o));
endmodule
