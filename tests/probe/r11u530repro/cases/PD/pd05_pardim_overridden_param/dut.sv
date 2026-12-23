// r11u530 grid PD: the dimensioned parameter itself overridden
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter bit [Cfg.B-1:0] P = '1) (output logic o);
  assign o = P[0];
endmodule
module top(output logic o);
  sub #(.P(3'b010)) u(.o(o));
endmodule
