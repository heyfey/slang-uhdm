package pk;
  typedef struct packed { logic [39:0] x; logic [39:0] y; } cfg_t;
  function automatic cfg_t mk(input logic [39:0] v);
    cfg_t r;
    r.x = v;
    r.y = ~v;
    return r;
  endfunction
endpackage
module leaf #(parameter pk::cfg_t CFG = pk::mk(40'h12_3456_789a)) (
  output logic [47:0] o, output logic [39:0] p [2]);
  assign o[39:0] = CFG.x;
  assign p[1] = CFG.y;
endmodule
module top (output logic [47:0] t, output logic [39:0] q [2]);
  leaf u0 (.o(t), .p(q));
  leaf #(.CFG(pk::mk(40'hff_0000_0001))) u1 (.o(), .p());
endmodule
