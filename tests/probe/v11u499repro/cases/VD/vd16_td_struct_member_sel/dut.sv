typedef enum {P, Q} e_t;
typedef struct packed { e_t b; logic [7:0] c; } s_t;
module top (output int o);
  s_t v;
  assign o = $bits(v) + $bits(v.b);
endmodule
