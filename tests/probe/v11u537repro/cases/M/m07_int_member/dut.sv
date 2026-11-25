module top(output int o);
  typedef struct packed {
    int a;
    bit [3:0] b;
  } s_t;
  parameter s_t P = '{a: 5, b: 4'h3};
  assign o = P.a;
endmodule
