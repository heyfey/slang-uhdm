module dut(output logic x);
  int a[2][$];
  always_comb x = a[0].size[0];
endmodule
