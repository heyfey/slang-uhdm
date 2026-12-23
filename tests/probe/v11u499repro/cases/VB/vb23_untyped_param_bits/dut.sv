typedef enum {A, B} e_t;
module top (output int o);
  parameter P = $bits(e_t);
  assign o = P;
endmodule
