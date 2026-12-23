module dut(input logic [7:0] a, output logic [7:0] y);
  assign y = '{default: a[1]};
endmodule
