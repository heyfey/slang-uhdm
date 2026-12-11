module top(output logic o);
  int q [$];
  initial o = q . size [0];
endmodule
