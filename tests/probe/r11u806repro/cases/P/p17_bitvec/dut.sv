module dut(input bit [7:0] a, output bit [7:0] y);
  assign y = '{7: a[0], default: a[1]};
endmodule
