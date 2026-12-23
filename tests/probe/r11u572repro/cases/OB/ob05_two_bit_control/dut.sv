// control: a two-bit literal is rewritten (range [1:0])
module dut (output int o);
  parameter P = 2'b11;
  assign o = P;
endmodule
