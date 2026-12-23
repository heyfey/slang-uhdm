typedef enum {A, B} e_t;
module sub (input e_t i, output int o);
  assign o = $bits(i);
endmodule
module top (input e_t i, output int o);
  sub u(i, o);
endmodule
