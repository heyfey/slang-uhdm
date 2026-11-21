typedef enum {A, B} e_t;
module top (output int o);
  e_t [1:0] v;
  assign o = $bits(v);
endmodule
