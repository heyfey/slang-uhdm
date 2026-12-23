// v11u797: the Cfg parameter is a module-level localparam of a package struct initialised from the package value
package cfg_pkg;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd8};
endpackage
module dut (output logic [7:0] b_o);
  import cfg_pkg::*;
  localparam cfg_t Cfg = DefaultCfg;
  typedef struct packed { logic [7:0] x; logic [7:0] y; } it_t;
  localparam it_t I = '{x: Cfg.XLEN'(1), y: Cfg.VLEN'(2)};
  assign b_o = I.y;
endmodule
