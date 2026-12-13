package pk;
  typedef struct packed { logic [7:0] a; logic [3:0] c; } cfg_t;
  function automatic cfg_t mk(input int k);
    cfg_t r;
    r.a = 8'(k * 3);
    r.c = 4'(k);
    return r;
  endfunction
endpackage
module leaf #(parameter pk::cfg_t CFG = pk::mk(5)) (output logic [7:0] q [2]);
  assign q[1] = CFG.a;
endmodule
module top (output logic [7:0] t [2], output logic [7:0] s [2]);
  leaf u0 (.q(t));
  leaf #(.CFG(pk::mk(9))) u1 (.q(s));
endmodule
