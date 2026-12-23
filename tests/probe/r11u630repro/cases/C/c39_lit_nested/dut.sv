module dut  (input a, output [2:0] w);
  assign w = {2'd1, {1'b1, 1'b0}};
endmodule
