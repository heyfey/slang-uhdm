// v11u530 attack PD: a dimensioned parameter in an interface
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
interface bif #(parameter pk::cfg_t Cfg = pk::C, parameter bit [Cfg.B-1:0] P = '1) ();
  logic d;
  assign d = P[0];
endinterface
module top(output logic o);
  bif b();
  assign o = b.d;
endmodule
