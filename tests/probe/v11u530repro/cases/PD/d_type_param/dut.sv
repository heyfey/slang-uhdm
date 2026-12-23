// v11u530 attack PD: a type parameter whose default packed dim reads a member
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter type T = logic [Cfg.A-1:0]) (output T o);
  assign o = '0;
endmodule
module top(output logic [3:0] o);
  sub u(.o(o));
endmodule
