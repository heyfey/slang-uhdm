package pk;
  typedef enum logic [1:0] {E0, E1, E2, E3} e_t;
  typedef struct packed { logic [7:0] x; e_t e; } cfg_t;
  function automatic cfg_t mk(input logic [7:0] v);
    cfg_t r;
    r.x = v;
    r.e = e_t'(v[1:0]);
    return r;
  endfunction
endpackage
module leaf #(parameter pk::cfg_t CFG = pk::mk(8'h06)) (output logic [7:0] o);
  assign o[3:0] = CFG.x;
endmodule
module top (output logic [7:0] t);
  leaf u0 (.o(t));
endmodule
