module top(output int o);
  typedef enum logic [3:0] {A0, A4 = 2'b11 + 2'b01} e_t;
  assign o = A4;
endmodule
