// § realParamReuseKeepsSize572: onto an int
module dut (output int o);
  parameter real R = 2.5;
  assign o = R;
endmodule
