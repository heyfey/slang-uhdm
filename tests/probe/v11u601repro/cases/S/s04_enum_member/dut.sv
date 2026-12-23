module dut(output int y);
  typedef enum logic [1:0] {A, B} e_t;
  typedef struct { e_t e; int b; } t;
  t s = '{B, 3};
  assign y = s.b;
endmodule
