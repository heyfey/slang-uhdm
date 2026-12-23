// r11u530 grid PV: an untyped localparam initialised by a member read
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C) (output logic [7:0] o);
  localparam D = Cfg.A;
  assign o = D;
endmodule
module top(output logic [7:0] o);
  sub u(.o(o));
endmodule
