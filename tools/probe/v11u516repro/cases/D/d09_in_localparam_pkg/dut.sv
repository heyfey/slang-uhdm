package pk;
  logic [3:0][7:0] arr [4];
endpackage
module dut(output int y);
  assign y = $bits(pk::arr[1]);
endmodule
