typedef enum {A, B} e_t;
module sub #(parameter type T = logic) (output int o);
  assign o = $bits(T);
endmodule
module top (output int o);
  sub #(.T(e_t)) u(o);
endmodule
