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
module top (output logic [7:0] oa, output logic [3:0] olo, output logic [7:0] on);
  localparam pk::cfg_t LCFG = pk::mk(8'h3c);
  assign oa = LCFG.a;
  assign olo = LCFG.n.lo;
  assign on = LCFG.n;
endmodule
