// a $unit:: parameter alone on the rhs
localparam int K = 3;
module dut(output int z);
  assign z = $unit::K;
endmodule
