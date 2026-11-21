typedef enum {A, B} e_t;
typedef struct { e_t f; byte g; } s_t;
module top (output int o);
  localparam int N = $bits(s_t);
  assign o = N;
endmodule
