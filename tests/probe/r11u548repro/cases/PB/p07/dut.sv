module m #(parameter int W = 8, type T = logic [W-1:0]) (input T a, output T b);
  localparam int L = W + 1;
  assign b = a + L;
endmodule
module dut (input logic [7:0] a, output logic [7:0] b);
  m u (.a(a), .b(b));
endmodule
