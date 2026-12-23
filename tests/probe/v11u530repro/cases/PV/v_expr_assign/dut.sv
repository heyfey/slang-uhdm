// v11u530 attack PV: member-read parameter in two continuous assigns, one an expression
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter D = Cfg.A) (output logic [7:0] o, output logic [7:0] p);
  assign o = D;
  assign p = D + 1;
endmodule
module top(output logic [7:0] o, output logic [7:0] p);
  sub u(.o(o), .p(p));
endmodule
