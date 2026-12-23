typedef enum {A, B} e_t;
typedef union packed { e_t f; logic [31:0] g; } u_t;
module top (output int o);
  assign o = $bits(u_t);
endmodule
