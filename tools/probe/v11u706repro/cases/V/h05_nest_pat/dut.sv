package pk;
  typedef struct packed { logic [1:0] hi; logic [1:0] lo; } in_t;
  typedef struct packed { logic [7:0] a; in_t n; } cfg_t;
  function automatic cfg_t mk(input int k);
    cfg_t r;
    r.a = 8'(k * 3);
    r.n = '{hi: 2'(k), lo: 2'(k)};
    return r;
  endfunction
endpackage
module leaf #(parameter pk::cfg_t CFG = pk::mk(5)) (output logic [1:0] oh, output logic [3:0] on);
  assign oh = CFG.n.hi;
  assign on = CFG.n;
endmodule
module top (output logic [1:0] h, output logic [3:0] n);
  leaf u0 (.oh(h), .on(n));
endmodule
