module dut(output logic [63:0] c);
  logic [63:0] v;
  always_comb v = {1, 2};
  assign c = v;
endmodule
