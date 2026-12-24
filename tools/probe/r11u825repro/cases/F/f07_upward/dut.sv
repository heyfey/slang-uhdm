// § forInitPathBaseLhs825: an upward hierarchical name as the for-init target
module top(output int o);
  int i;
  initial begin o = 0; for (top.i = 0; top.i < 3; top.i++) o++; end
endmodule
