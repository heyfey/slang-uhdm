module dut(output logic x);
  int q[$];
  always_comb x = q.size[0] & q.size[1];
endmodule
