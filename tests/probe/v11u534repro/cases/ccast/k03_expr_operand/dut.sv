module dut(input logic [7:0] a, b, output logic [7:0] y);
  assign y = const'(a + b) & b;
endmodule
