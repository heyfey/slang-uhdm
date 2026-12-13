package pk;
  typedef struct packed { logic [7:0] x; logic [7:0] y; } cfg_t;
  typedef struct packed { logic [7:0] f; logic [7:0] g; } out_t;
  function automatic cfg_t mk(input logic [7:0] v);
    return '{x: v, y: ~v};
  endfunction
endpackage
module leaf #(parameter pk::cfg_t CFG = pk::mk(8'h01)) (
  output logic [7:0] o);
  assign o[3:0] = CFG.x;
endmodule
module top (output logic [7:0] t);
  leaf u0 (.o(t));
endmodule
