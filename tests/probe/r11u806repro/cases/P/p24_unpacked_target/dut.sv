module dut(input logic [7:0] a, output logic y);
  logic m [0:7];
  assign m = '{7: a[0], default: a[1]};
  assign y = m[0];
endmodule
