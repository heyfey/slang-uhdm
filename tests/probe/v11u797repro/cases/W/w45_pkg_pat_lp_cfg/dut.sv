// v11u797: Cfg's default is a package localparam (w45 given by a pattern, w42 by a call)
package cfg_pkg;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  function automatic cfg_t mk(int unsigned x);
    cfg_t r;
    r.XLEN = x;
    r.VLEN = x;
    return r;
  endfunction
  localparam cfg_t DefaultCfg = '{XLEN: 8, VLEN: 8};
endpackage
module dut #(parameter cfg_pkg::cfg_t Cfg = cfg_pkg::DefaultCfg) (output logic [7:0] b_o);
  typedef struct packed { logic [7:0] x; logic [7:0] y; } it_t;
  localparam it_t I = '{x: Cfg.XLEN'(1), y: Cfg.XLEN'(2)};
  assign b_o = I.y;
endmodule
