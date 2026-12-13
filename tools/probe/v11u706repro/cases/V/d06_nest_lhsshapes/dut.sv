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
  output logic [7:0] osel, output logic [15:0] ow, output logic [3:0] ph, pl);
  wire [3:0] wlo = CFG.n.lo;
  assign osel[3:0] = CFG.n.lo;
  assign osel[7:4] = CFG.n.hi;
  assign ow[15:8] = CFG.a;
  assign ow[7:0] = CFG.n;
  assign {ph, pl} = CFG.a;
endmodule
module top (output logic [7:0] s0, output logic [15:0] w0, output logic [3:0] h0, l0);
  leaf u0 (.osel(s0), .ow(w0), .ph(h0), .pl(l0));
endmodule
