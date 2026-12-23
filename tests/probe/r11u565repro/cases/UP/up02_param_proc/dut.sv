// a $unit:: parameter in always_comb
localparam int K = 3;
module dut(input int a, output int z);
  always_comb z = a + $unit::K;
endmodule
