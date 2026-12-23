typedef enum {A, B} e_t;
module top (output int o);
  e_t v [3];
  assign o = $bits(v[1]);
endmodule
