// v11u530 attack PV: an interface parameter initialised by a member read
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
interface bif #(parameter pk::cfg_t Cfg = pk::C, parameter D = Cfg.B) ();
  logic [7:0] d;
  assign d = D;
endinterface
module top(output logic [7:0] o);
  bif b();
  assign o = b.d;
endmodule
