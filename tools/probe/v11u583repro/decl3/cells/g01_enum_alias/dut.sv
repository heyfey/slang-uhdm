package p;
  typedef enum int { E0, E1, E2 } e_t;
  typedef struct packed { e_t e; int a; } cfg_t;
  typedef cfg_t alias_t;
  localparam alias_t D = '{e: E2, a: 1};
  localparam cfg_t C = '{e: D.e, a: D.a};
endpackage
module top (output int o);
  assign o = p::C.a;
endmodule
