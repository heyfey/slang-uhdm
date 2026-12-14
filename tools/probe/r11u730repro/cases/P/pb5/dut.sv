package pack;
  localparam int W = 3;
  localparam int A [2] = '{W, 4};
endpackage
module dut(output int o);
  import pack::*;
  assign o = A[0];
endmodule
