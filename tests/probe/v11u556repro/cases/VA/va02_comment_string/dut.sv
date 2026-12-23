int label = 7;
int used = 1;
module top(output int o);
  // label is only in this comment
  initial $display("label %0d", used);
  assign o = used;
endmodule
