module m #(parameter int W = 2, int unsigned V = 3, type T = logic [W-1:0], type U = T) (input T a, output U o);
  assign o = a ^ V;
endmodule
module dut (input logic [1:0] a, output logic [1:0] o);
  m u (.a(a), .o(o));
endmodule
