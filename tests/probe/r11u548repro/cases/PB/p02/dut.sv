module m #(parameter int W = 0, parameter type T = logic [W-1:0]) (input T a, output T b);
  assign b = ~a;
endmodule
module dut (input logic [7:0] a, output logic [7:0] b);
  m #(.W(8)) u (.a(a), .b(b));
endmodule
