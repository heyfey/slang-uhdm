package pk;
  typedef struct packed { int unsigned XLEN; int unsigned AW; } cfg_t;
  localparam cfg_t PCfg = '{XLEN: 8, AW: 4};
  function automatic cfg_t build(int unsigned x);
    cfg_t c;
    c.XLEN = x;
    c.AW = x / 2;
    return c;
  endfunction
  localparam cfg_t FCfg = build(16);
endpackage
module leaf #(parameter pk::cfg_t Cfg = pk::PCfg) (input logic [3:0] d, output logic [15:0] q, output logic [15:0] r);
  localparam logic [15:0] ONE = 16'(Cfg.XLEN'(1));
  function automatic logic [15:0] grow(logic [3:0] x);
    return 16'(Cfg.XLEN'(x)) + 16'(Cfg.AW'(1));
  endfunction
  assign q = 16'(Cfg.XLEN'(d)) ^ ONE;
  always_comb r = grow(d) | 16'(Cfg.AW'(d));
endmodule
module top (input logic [3:0] d, output logic [15:0] q0, output logic [15:0] r0, output logic [15:0] q1, output logic [15:0] r1,
            output logic [15:0] q2, output logic [15:0] r2, output logic [7:0] t);
  localparam pk::cfg_t LCfg = '{XLEN: 12, AW: 6};
  leaf u0 (.d(d), .q(q0), .r(r0));
  leaf #(.Cfg(pk::FCfg)) u1 (.d(d), .q(q1), .r(r1));
  leaf #(.Cfg(LCfg)) u2 (.d(d), .q(q2), .r(r2));
  assign t = 8'(pk::PCfg.AW'(d)) + 8'(LCfg.AW'(1));
endmodule
