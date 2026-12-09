module top(input logic [3:0] wv, input logic [1:0] k, output logic o);
  typedef struct packed { logic [3:0] fa; logic [1:0] fb; } el_t;
  typedef struct { logic [3:0] fa; logic [1:0] fb; } ue_t;
  ue_t ua [2];
  el_t sa [2];
  always_comb begin
    ua[1].fa[3:0] = wv;
  end
  assign o = sa[0].fa[0];
endmodule
