// v11u530 attack PV: member-read parameter where the struct is overridden from above
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter D = Cfg.A) (output logic [7:0] o);
  assign o = D;
endmodule
module top(output logic [7:0] o1, output logic [7:0] o2);
  sub u1(.o(o1));
  sub #(.Cfg('{A: 9, B: 1})) u2(.o(o2));
endmodule
