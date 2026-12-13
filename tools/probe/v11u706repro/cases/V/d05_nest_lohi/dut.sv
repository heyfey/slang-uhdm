package pk;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } in_t;
  typedef struct packed { logic [7:0] a; in_t n; logic b; logic [15:0] w; } cfg_t;
  function automatic cfg_t mk(input logic [7:0] x);
    cfg_t r;
    r.a = x;
    r.n.lo = x[3:0];
    r.n.hi = x[7:4];
    r.b = x[0];
    r.w = {x, x};
    return r;
  endfunction
endpackage
module leaf #(parameter pk::cfg_t CFG = pk::mk(8'h5a)) (
  output logic [7:0] oa, output logic [3:0] ohi, output logic [3:0] olo, output logic [7:0] on);
  assign oa = CFG.a;
  assign ohi = CFG.n.hi;
  assign olo = CFG.n.lo;
  assign on = CFG.n;
endmodule
module top (output logic [7:0] a0, output logic [3:0] h0, l0, output logic [7:0] n0);
  leaf u0 (.oa(a0), .ohi(h0), .olo(l0), .on(n0));
endmodule
