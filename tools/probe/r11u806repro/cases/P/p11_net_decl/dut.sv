module dut(input logic [7:0] a, output logic [7:0] y);
  wire logic [7:0] w = '{7: a[0], default: a[1]};
  assign y = w;
endmodule
