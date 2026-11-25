module dut(input logic [7:0] a, output logic y);
  assign y = const'(a[3]);
endmodule
