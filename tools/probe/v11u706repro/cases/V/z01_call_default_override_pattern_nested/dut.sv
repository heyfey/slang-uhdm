package pk;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } in_t;
  typedef struct packed { logic [7:0] a; in_t n; logic b; logic [15:0] w; } cfg_t;
  function automatic cfg_t mk(input logic [7:0] x);
    cfg_t r;
    r.a = x;
    r.n.hi = x[7:4];
    r.n.lo = x[3:0];
    r.b = x[0];
    r.w = {x, x};
    return r;
  endfunction
endpackage
module leaf #(parameter pk::cfg_t CFG = pk::mk(8'h5a)) (
  output logic [7:0] oa, output logic [3:0] ohi, output logic ob,
  output logic [15:0] ow, output logic [7:0] on, output logic [7:0] osel);
  assign oa = CFG.a;
  assign ohi = CFG.n.hi;
  assign ob = CFG.b;
  assign ow = CFG.w;
  assign on = CFG.n;
  wire [3:0] wlo = CFG.n.lo;
  assign osel[3:0] = CFG.n.lo;
  assign osel[7:4] = CFG.a[7:4];
endmodule
module top (
  output logic [7:0] a0, a1, a2, output logic [3:0] h0, h1, h2,
  output logic b0, b1, b2, output logic [15:0] w0, w1, w2,
  output logic [7:0] n0, n1, n2, output logic [7:0] s0, s1, s2);
  leaf u0 (.oa(a0), .ohi(h0), .ob(b0), .ow(w0), .on(n0), .osel(s0));
  leaf #(.CFG(pk::mk(8'hc3))) u1 (.oa(a1), .ohi(h1), .ob(b1), .ow(w1), .on(n1), .osel(s1));
  leaf #(.CFG('{a: 8'h11, n: '{hi: 4'h2, lo: 4'h3}, b: 1'b1, w: 16'h4455}))
    u2 (.oa(a2), .ohi(h2), .ob(b2), .ow(w2), .on(n2), .osel(s2));
endmodule
