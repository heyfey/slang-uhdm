module top;
  typedef struct packed { logic [39:0] a; logic [39:0] b; } s_t;
  parameter s_t P = '{a: 40'd1, b: 40'd2};
endmodule
