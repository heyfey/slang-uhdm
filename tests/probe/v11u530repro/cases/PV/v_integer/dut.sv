// v11u530 attack PV: a parameter integer initialised by an int unsigned member
package pk;
  typedef struct packed { int unsigned A; int unsigned B; logic [3:0] m; bit b; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3, m: 4'h9, b: 1'b1};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter integer D = Cfg.B) (output logic [7:0] o);
  assign o = D;
endmodule
module top(output logic [7:0] o);
  sub u(.o(o));
endmodule
