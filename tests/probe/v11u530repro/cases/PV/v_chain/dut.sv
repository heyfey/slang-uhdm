// v11u530 attack PV: a parameter initialised by a member read, another by that parameter
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter D = Cfg.A, parameter E = D) (output logic [7:0] o, output logic [7:0] p);
  assign o = D;
  assign p = E;
endmodule
module top(output logic [7:0] o, output logic [7:0] p);
  sub u(.o(o), .p(p));
endmodule
