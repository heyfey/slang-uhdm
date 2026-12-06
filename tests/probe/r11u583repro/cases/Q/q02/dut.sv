package p;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef struct packed { int a; int b; } cfg_t;
  localparam cfg_t D = '{a: (1 << E1) | (1 << E2), b: 2};
  localparam cfg_t C = '{a: D.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
