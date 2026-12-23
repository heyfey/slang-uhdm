// r11u530 grid PD: pd02 with the dimensioned parameter read `P[0]` (residue: the elaborated select fold)
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = '0, parameter bit [Cfg.B-1:0] P = '1) (output logic o);
  assign o = P[0];
endmodule
module top(output logic o);
  sub #(.Cfg(pk::C)) u(.o(o));
endmodule
