module top(output logic o);
  int q [$];
  initial o = q.size[q.size[0]];
endmodule
