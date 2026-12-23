module dut(input logic [7:0] a, output logic [3:-4] y);
  assign y = '{2: a[0], default: a[1]};
endmodule
