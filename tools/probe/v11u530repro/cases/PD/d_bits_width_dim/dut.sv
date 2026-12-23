// v11u530 attack PD: a packed dim reading $bits of a vector member
package pk;
  typedef struct packed { int unsigned A; int unsigned B; logic [3:0] m; bit b; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3, m: 4'h9, b: 1'b1};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter bit [$bits(Cfg.m)-1:0] P = '1) (output logic o);
  assign o = P[0];
endmodule
module top(output logic o);
  sub u(.o(o));
endmodule
