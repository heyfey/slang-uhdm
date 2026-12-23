module dut(output int y);
  typedef struct { time tm; int b; } t;
  t s = '{1, 2};
  assign y = s.b;
endmodule
