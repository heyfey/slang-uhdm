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
  output logic [7:0] oa, output logic [3:0] olo);
  assign oa = CFG.a;
  assign olo = CFG.n.lo;
endmodule
module top (output logic [7:0] a [3], output logic [3:0] l [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    leaf u (.oa(a[i]), .olo(l[i]));
  end
endmodule
