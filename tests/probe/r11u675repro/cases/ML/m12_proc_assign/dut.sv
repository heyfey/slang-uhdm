module dut(output logic [63:0] y);
  always_comb y = "abc\
defg";
endmodule
