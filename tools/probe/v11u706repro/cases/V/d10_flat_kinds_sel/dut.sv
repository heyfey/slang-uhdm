package pk;
  typedef enum logic [1:0] {E0, E1, E2, E3} e_t;
  typedef struct packed { logic [7:0] x; logic [7:0] y; e_t e; int unsigned u; logic signed [5:0] s; } cfg_t;
  typedef struct packed { logic [7:0] f; logic [7:0] g; } out_t;
  function automatic cfg_t mk(input logic [7:0] v);
    cfg_t r;
    r.x = v;
    r.y = ~v;
    r.e = E2;
    r.u = 7;
    r.s = -3;
    return r;
  endfunction
endpackage
module leaf #(parameter pk::cfg_t CFG = pk::mk(8'h01)) (
  output logic [7:0] oe, output logic [39:0] ou, output logic [7:0] os);
  assign oe[1:0] = CFG.e;
  assign ou[31:0] = CFG.u;
  assign os[5:0] = CFG.s;
  assign oe[7] = CFG.x[0];
endmodule
module top (output logic [7:0] e0, output logic [39:0] u0o, output logic [7:0] s0);
  leaf u0 (.oe(e0), .ou(u0o), .os(s0));
endmodule
