module top(input logic [3:0] wv, input logic [1:0] k, output logic o);
  typedef struct packed { logic [3:0] fa; logic [1:0] fb; } el_t;
  el_t sa [2];
  localparam int B = 0;
  always_comb sa[1].fa[B+:4] = wv;
  assign o = sa[0].fa[0];
endmodule
