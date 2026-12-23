module dut(input logic [7:0] a, output logic [7:0] y);
  assign y = '{default: '0, 7: a[0]};
endmodule
