module m #(type T = logic [7:0], parameter int W = 1) (input T a, output T b);
  assign b = a + W;
endmodule
module dut (input logic [7:0] a, output logic [7:0] b);
  m #(.W(3)) u (.a(a), .b(b));
endmodule
