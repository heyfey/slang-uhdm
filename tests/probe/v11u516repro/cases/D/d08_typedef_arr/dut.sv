module dut(output int y);
  typedef logic [3:0][7:0] w_t;
  w_t arr [3];
  assign y = $bits(arr[0]);
endmodule
