`define SZ q.size
module top(output logic o);
  int q [$];
  initial o = `SZ[0];
endmodule
