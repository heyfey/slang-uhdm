module top(output logic o);
  int q [$];
  int d [];
  initial o = d.size[1] ^ q.size[2];
endmodule
