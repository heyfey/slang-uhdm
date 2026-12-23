module dut(input logic [7:0] a, output logic [1:0] y);
  assign y = '{1: a[0], 0: a[1]};
endmodule
