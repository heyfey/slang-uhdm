module m #(parameter int A = 1, int B = 2, type T = logic [7:0]) (input T a, output T b);
  assign b = a + A + B;
endmodule
module dut (input logic [7:0] a, output logic [7:0] b);
  m #(.B(5)) u (.a(a), .b(b));
endmodule
