module top(output logic o);
  typedef struct { int q [$]; } s_t;
  s_t a [2];
  initial o = a[0].q.size[0];
endmodule
