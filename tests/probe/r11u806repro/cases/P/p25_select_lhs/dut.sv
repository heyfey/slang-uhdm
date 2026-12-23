module dut(input logic [7:0] a, output logic [7:0] y);
  assign y[7:0] = '{7: a[0], default: a[1]};
endmodule
