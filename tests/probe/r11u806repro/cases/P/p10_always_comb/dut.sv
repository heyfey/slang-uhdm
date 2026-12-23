module dut(input logic [7:0] a, output logic [7:0] y);
  always_comb y = '{7: a[0], default: a[1]};
endmodule
