int label = 7;
int used = 1;
`define MAC(x) (x + label)
module top(output int o);
`ifdef NOT_DEFINED
  assign o = label;
`else
  assign o = used;
`endif
endmodule
