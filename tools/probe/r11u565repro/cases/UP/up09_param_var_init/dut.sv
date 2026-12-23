// a $unit:: parameter in a module variable initializer
localparam int K = 3;
module dut(output int z);
  int v = $unit::K;
  assign z = v;
endmodule
