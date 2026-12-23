module dut(input logic [7:0] a, output logic [7:0] y);
  assign y = '{7: 1'b1, default: a[1]};
endmodule
