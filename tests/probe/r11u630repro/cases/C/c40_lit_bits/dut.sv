module dut  (input a, output [32:0] w);
  assign w = {$bits(a), 1'b0};
endmodule
