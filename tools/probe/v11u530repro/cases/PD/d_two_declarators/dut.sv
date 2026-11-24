// v11u530 attack PD: one parameter declaration with two declarators sharing a member-read dimension
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C) (output logic o);
  localparam bit [Cfg.B-1:0] P = '1, Q = '0;
  assign o = P[0] ^ Q[0];
endmodule
module top(output logic o);
  sub u(.o(o));
endmodule
