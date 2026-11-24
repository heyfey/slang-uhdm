// v11u530 attack PD: a parameter with a packed dim and an unpacked dim both reading members
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter bit [Cfg.A-1:0] P [Cfg.B] = '{default: '1}) (output logic o);
  assign o = P[0][0];
endmodule
module top(output logic o);
  sub u(.o(o));
endmodule
