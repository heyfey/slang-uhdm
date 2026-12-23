package pk;
  typedef struct packed { logic [7:0] x; logic [7:0] y; } cfg_t;
  typedef struct packed { logic [7:0] f; logic [7:0] g; } out_t;
  function automatic cfg_t mk(input logic [7:0] v);
    return '{x: v, y: ~v};
  endfunction
endpackage
module leaf #(parameter pk::cfg_t CFG = pk::mk(8'h01)) (
  output logic [7:0] q [2]);
  assign q[1][3:0] = CFG.x;
endmodule
module top (output logic [7:0] t [2]);
  leaf u0 (.q(t));
endmodule
