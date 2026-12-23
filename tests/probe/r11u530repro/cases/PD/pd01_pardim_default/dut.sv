// r11u530 grid PD: a parameter's own packed dimension reads a struct-pattern parameter's member (no override)
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter bit [Cfg.B-1:0] P = '1) (output logic o);
  assign o = 1'b0;
endmodule
module top(output logic o);
  sub u(.o(o));
endmodule
