// r11u530 grid PD: an unpacked dimension of a parameter
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter int P [Cfg.B] = '{1, 2, 3}) (output logic o);
  assign o = P[0][0];
endmodule
module top(output logic o);
  sub u(.o(o));
endmodule
