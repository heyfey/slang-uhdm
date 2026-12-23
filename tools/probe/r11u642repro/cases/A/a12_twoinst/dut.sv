package cfg_pkg;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd16, VLEN: 32'd16};
  typedef struct packed { int unsigned XLEN; } u_t;
  function automatic cfg_t build_config(u_t c);
    cfg_t r;
    r.XLEN = c.XLEN;
    r.VLEN = c.XLEN;
    return r;
  endfunction
  localparam u_t Base = '{XLEN: 32'd16};
endpackage
module sub #(parameter cfg_pkg::cfg_t Cfg = cfg_pkg::DefaultCfg) (input logic a, output logic [15:0] b);
  localparam type it_t = struct packed { logic [15:0] x; logic [15:0] y; };
  localparam it_t I = '{x: Cfg.XLEN'(1), y: Cfg.XLEN'(2)};
  assign b = a ? I.x : I.y;
endmodule
module dut (input logic a, output logic [15:0] b, c);
  sub #(.Cfg('{XLEN: 32'd8, VLEN: 32'd8})) u (.a(a), .b(b));
  sub u2 (.a(a), .b(c));
endmodule
