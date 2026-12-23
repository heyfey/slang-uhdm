module dut(input logic [7:0] a, output logic [7:0] y);
  assign y = '{default: 4'hF, 7: a[0]};
endmodule
