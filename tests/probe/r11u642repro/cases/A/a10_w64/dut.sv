package cfg_pkg;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd64, VLEN: 32'd64};
  typedef struct packed { int unsigned XLEN; } u_t;
  function automatic cfg_t build_config(u_t c);
    cfg_t r;
    r.XLEN = c.XLEN;
    r.VLEN = c.XLEN;
    return r;
  endfunction
  localparam u_t Base = '{XLEN: 32'd16};
endpackage
module dut #(parameter cfg_pkg::cfg_t Cfg = cfg_pkg::DefaultCfg) (input logic a, output logic [63:0] b);
  localparam type it_t = struct packed { logic [63:0] x; logic [63:0] y; };
  localparam it_t I = '{x: Cfg.VLEN'(1), y: Cfg.XLEN'(2)};
  assign b = a ? I.x : I.y;
endmodule
