typedef enum logic [1:0] {A, B} t_t;
module t(input t_t x, output o);
  assign o = ^x;
endmodule
