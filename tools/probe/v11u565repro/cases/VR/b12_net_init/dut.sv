// a $unit:: parameter in a net declaration assignment (law abstains)
parameter int K = 6;
module dut(input int a, output int z);
  wire [31:0] w = a + $unit::K;
  assign z = w;
endmodule
