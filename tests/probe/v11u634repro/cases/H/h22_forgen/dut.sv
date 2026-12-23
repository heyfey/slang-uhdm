module top(input logic [3:0] wv, input logic [1:0] k, output logic o);
  typedef struct packed { logic [3:0] fa; logic [1:0] fb; } el_t;
  el_t sa [2];
  for (genvar gi = 0; gi < 2; gi++) begin : gl
    always_comb sa[gi].fa[3:0] = wv;
  end
  assign o = sa[0].fa[0];
endmodule
