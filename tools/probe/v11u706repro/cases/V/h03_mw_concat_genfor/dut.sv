package pk;
  typedef struct packed { logic [7:0] a; logic [3:0] c; } cfg_t;
  function automatic cfg_t mk(input int k);
    cfg_t r;
    r.a = 8'(k * 3);
    r.c = 4'(k);
    return r;
  endfunction
endpackage
module leaf #(parameter pk::cfg_t CFG = pk::mk(5)) (output logic [3:0] ph, pl);
  assign {ph, pl} = CFG.a;
endmodule
module top (output logic [3:0] h [3], output logic [3:0] l [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    leaf u (.ph(h[i]), .pl(l[i]));
  end
endmodule
