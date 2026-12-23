// v11u530 attack PV: an untyped parameter initialised by a typedef'd member
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
typedef logic [3:0] nib_t;
typedef struct packed { nib_t a; nib_t b; } s_t;
module sub #(parameter s_t Cfg = '{a: 4'h5, b: 4'h6}, parameter D = Cfg.b) (output logic [3:0] o);
  assign o = D;
endmodule
module top(output logic [3:0] o);
  sub u(.o(o));
endmodule
