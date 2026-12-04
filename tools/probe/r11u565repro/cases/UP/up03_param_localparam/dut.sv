// a $unit:: parameter in a localparam value
localparam int K = 3;
module dut(output int z);
  localparam int L = $unit::K + 1;
  assign z = L;
endmodule
