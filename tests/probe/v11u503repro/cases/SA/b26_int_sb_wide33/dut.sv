module top(output int o);
  parameter int P = 33'sb1_0000_0000_0000_0000_0000_0000_0000_0001;
  assign o = P;
endmodule
