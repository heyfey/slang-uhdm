// pass 797: a member-width setter cast in two instances whose struct parameter overrides differ
package cfg_pkg;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd8};
endpackage
module child #(parameter cfg_pkg::cfg_t Cfg = cfg_pkg::DefaultCfg) (output logic [7:0] b_o);
  typedef struct packed { logic [7:0] x; logic [7:0] y; } it_t;
  localparam it_t I = '{x: Cfg.XLEN'(1), y: Cfg.XLEN'(2)};
  assign b_o = I.y;
endmodule
module dut (output logic [7:0] a, b);
  child #(.Cfg('{XLEN: 32'd8, VLEN: 32'd8})) u0 (.b_o(a));
  child #(.Cfg('{XLEN: 32'd6, VLEN: 32'd8})) u1 (.b_o(b));
endmodule
