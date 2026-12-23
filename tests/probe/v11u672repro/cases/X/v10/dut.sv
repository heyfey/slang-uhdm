module top(output int o);
  int q [$];
  initial o = q.min[0];
endmodule
