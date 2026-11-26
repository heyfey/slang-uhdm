module m #(parameter int W = 2, type T = logic [W-1:0], int Z = 1) (input T a, output T o);
  localparam int K = Z + 1;
  assign o = a + K;
endmodule
module dut (input logic [3:0] a, output logic [3:0] o);
  m #(.W(4), .Z(2)) u (.a(a), .o(o));
endmodule
