// v11u530 attack PV: a parameter of a typedef type initialised by a same-width member
package pk;
  typedef struct packed { int unsigned A; int unsigned B; logic [3:0] m; bit b; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3, m: 4'h9, b: 1'b1};
endpackage
typedef logic [3:0] nib_t;
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter nib_t D = Cfg.m) (output logic [3:0] o);
  assign o = D;
endmodule
module top(output logic [3:0] o);
  sub u(.o(o));
endmodule
