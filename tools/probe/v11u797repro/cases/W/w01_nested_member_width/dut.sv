// v11u797: the cast width is a NESTED struct-parameter member (Cfg.sub.W)
package cfg_pkg;
  typedef struct packed { int unsigned W; int unsigned V; } sub_t;
  typedef struct packed { sub_t sub; int unsigned XLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{sub: '{W: 32'd8, V: 32'd4}, XLEN: 32'd8};
endpackage
module dut #(parameter cfg_pkg::cfg_t Cfg = cfg_pkg::DefaultCfg) (output logic [7:0] b_o);
  typedef struct packed { logic [7:0] x; logic [7:0] y; } it_t;
  localparam it_t I = '{x: Cfg.sub.W'(1), y: Cfg.sub.W'(2)};
  assign b_o = I.y;
endmodule
