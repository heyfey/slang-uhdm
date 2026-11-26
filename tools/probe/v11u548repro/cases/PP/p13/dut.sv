module m #(parameter int W = 2, localparam int L = W * 2, int X = 5, type T = logic [L-1:0]) (input T a, output T o);
  assign o = a + X;
endmodule
module dut (input logic [3:0] a, output logic [3:0] o);
  m u (.a(a), .o(o));
endmodule
