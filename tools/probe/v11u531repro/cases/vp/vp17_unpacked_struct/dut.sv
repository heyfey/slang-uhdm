module ip #(parameter int A = 5) (output int o);
  typedef struct { int a; int b; } s_t;
  localparam s_t S = '{a: A, b: 3};
  assign o = S.a + S.b;
endmodule
module top (output int o);
  ip #(.A(9)) u (.o);
endmodule
