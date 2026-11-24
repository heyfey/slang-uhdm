// v11u530 attack PD: two instances with different struct overrides, dimensioned parameter
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter bit [Cfg.B-1:0] P = '1) (output logic o);
  assign o = 1'b0;
endmodule
module top(output logic o1, output logic o2);
  sub u1(.o(o1));
  sub #(.Cfg('{A: 2, B: 5})) u2(.o(o2));
endmodule
