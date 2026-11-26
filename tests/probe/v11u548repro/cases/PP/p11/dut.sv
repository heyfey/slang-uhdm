module m #(parameter int W = 4, parameter type T = logic [W-1:0]) (input T a, output T o);
  assign o = a;
endmodule
module dut (input logic [3:0] a, output logic [3:0] o);
  m u (.a(a), .o(o));
endmodule
