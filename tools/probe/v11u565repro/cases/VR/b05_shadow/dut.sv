// a $unit:: parameter shadowed by a module localparam of the same name
parameter int K = 3;
module dut(input int a, output int z, output int y);
  localparam int K = 7;
  assign z = a + $unit::K;
  assign y = a + K;
endmodule
