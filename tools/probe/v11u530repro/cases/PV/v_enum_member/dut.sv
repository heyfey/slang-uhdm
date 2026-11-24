// v11u530 attack PV: an untyped parameter initialised by an enum member read
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
typedef enum logic [1:0] {E0, E1, E2} e_t;
typedef struct packed { e_t m; logic [3:0] n; } s_t;
module sub #(parameter s_t Cfg = '{m: E2, n: 4'h3}, parameter D = Cfg.m) (output logic [1:0] o);
  assign o = D;
endmodule
module top(output logic [1:0] o);
  sub u(.o(o));
endmodule
