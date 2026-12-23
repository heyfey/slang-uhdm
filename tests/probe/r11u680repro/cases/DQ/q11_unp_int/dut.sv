module top(output int o);
  int m [0:3];
  assign m = '{default: 5};
  assign o = m[0];
endmodule
