// v11u797: the read member is SIGNED and the cast value negative
package cfg_pkg;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd8};
endpackage
module dut #(parameter cfg_pkg::cfg_t Cfg = cfg_pkg::DefaultCfg) (output logic signed [7:0] b_o);
  typedef struct packed { logic signed [7:0] x; logic signed [7:0] y; } it_t;
  localparam it_t I = '{x: Cfg.XLEN'(1), y: Cfg.XLEN'(-3)};
  assign b_o = I.y;
endmodule
