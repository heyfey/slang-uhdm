module m #(parameter int A = 1, type T = logic [7:0], parameter int B = 2) (input T a, output T b);
  assign b = a + A + B;
endmodule
module dut (input logic [7:0] a, output logic [7:0] b);
  m #(.A(3)) u (.a(a), .b(b));
endmodule
