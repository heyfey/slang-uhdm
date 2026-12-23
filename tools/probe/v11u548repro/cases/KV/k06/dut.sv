module dut (output int d);
  assign d = $dimensions(bit [3:0][1:0]);
endmodule
