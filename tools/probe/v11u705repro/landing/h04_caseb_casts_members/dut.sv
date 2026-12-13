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
package q;
  typedef struct packed { int unsigned W; logic F; } cfg_t;
  function automatic cfg_t mk(int unsigned w);
    cfg_t r;
    r.W = w;
    r.F = 1'b1;
    return r;
  endfunction
endpackage
module cb #(parameter q::cfg_t C = q::mk(16)) (input logic [1:0] a, output logic [15:0] o);
  localparam type it_t = struct packed { logic [C.W-1:0] A; logic [C.W-1:0] B; logic [C.W-1:0] Z; logic G; };
  localparam it_t P = '{A: C.W'(5) | C.W'(2), B: (C.W'(1) << 3) | C.W'(8), Z: C.W'(4) | C.W'(1) | C.W'(2), G: C.F};
  assign o = a[1] ? P.A : a[0] ? P.B : P.Z;
endmodule
module cbtop (input logic [1:0] a, output logic [15:0] o0, output logic [15:0] o1);
  cb u0 (.a(a), .o(o0));
  cb #(.C(q::mk(8))) u1 (.a(a), .o(o1[7:0]));
  assign o1[15:8] = '0;
endmodule
