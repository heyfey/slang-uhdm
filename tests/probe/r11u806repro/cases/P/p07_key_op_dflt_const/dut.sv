module dut(input logic [7:0] a, output logic [7:0] y);
  assign y = '{7: a[0] & a[1], default: 1'b0};
endmodule
