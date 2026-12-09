module top(input logic [3:0] wv, input logic [1:0] k, output logic o);
  typedef struct packed { logic [3:0] fa; logic [1:0] fb; } el_t;
  el_t sa [2];
  always_comb if (k[0]) sa[1].fa[3:0] = wv; else sa[1].fa[3:0] = ~wv;
  assign o = sa[0].fa[0];
endmodule
