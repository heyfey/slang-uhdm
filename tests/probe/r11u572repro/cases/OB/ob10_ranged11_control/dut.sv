// control: the range [1:1] is rewritten (lr != 0)
module dut (output int o);
  parameter [1:1] P = 1'b1;
  assign o = P;
endmodule
