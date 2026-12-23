module dut(input bit [7:0] a, output bit [7:0] y);
  assign y = '{default: 0, 7: a[0]};
endmodule
