// v11u530 attack PV: an untyped parameter initialised by a nested-struct member read
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
typedef struct packed { logic [3:0] q; logic [1:0] r; } in_t;
typedef struct packed { in_t n; logic [2:0] t; } s_t;
module sub #(parameter s_t Cfg = '{n: '{q: 4'ha, r: 2'b01}, t: 3'b101}, parameter D = Cfg.n) (output logic [5:0] o);
  assign o = D;
endmodule
module top(output logic [5:0] o);
  sub u(.o(o));
endmodule
