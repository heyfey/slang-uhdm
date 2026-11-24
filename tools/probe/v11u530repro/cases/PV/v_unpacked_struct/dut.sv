// v11u530 attack PV: an untyped parameter initialised by a member of an unpacked struct parameter
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
typedef struct { int a; int b; } u_t;
module sub #(parameter u_t Cfg = '{a: 5, b: 6}, parameter D = Cfg.b) (output logic [7:0] o);
  assign o = D;
endmodule
module top(output logic [7:0] o);
  sub u(.o(o));
endmodule
