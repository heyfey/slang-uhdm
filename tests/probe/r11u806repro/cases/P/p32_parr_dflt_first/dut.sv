module dut(input logic [7:0] a, output logic [1:0][3:0] y);
  assign y = '{default: 8'h5, 1: a[3:0]};
endmodule
