typedef enum {X, Y} e_t;
typedef struct packed { e_t a; enum {P, Q} b; logic c; } s_t;
module top (output int o);
  localparam int N = $bits(s_t);
  s_t v;
  assign o = N + $bits(v);
endmodule
