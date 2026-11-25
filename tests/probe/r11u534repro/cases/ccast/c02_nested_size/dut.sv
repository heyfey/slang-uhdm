module dut(input logic [7:0] a, b, output logic [8:0] s);
  assign s = const'(a) + const'(9'(b));
endmodule
