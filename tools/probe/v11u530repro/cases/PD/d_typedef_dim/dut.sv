// v11u530 attack PD: a localparam typed by a typedef whose dim reads a member
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C) (output logic o);
  typedef logic [Cfg.B-1:0] w_t;
  localparam w_t P = '1;
  assign o = P[0];
endmodule
module top(output logic o);
  sub u(.o(o));
endmodule
