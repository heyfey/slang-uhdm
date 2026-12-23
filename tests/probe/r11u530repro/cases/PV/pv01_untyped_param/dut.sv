// r11u530 grid PV: an untyped parameter initialised by a member read (NoReducTypespec's DEBUG)
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter D = Cfg.A) (output logic [7:0] o);
  assign o = D;
endmodule
module top(output logic [7:0] o);
  sub u(.o(o));
endmodule
