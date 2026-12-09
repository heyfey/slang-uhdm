module top(input logic [3:0] wv, input logic [1:0] k, output logic o);
  typedef struct packed { logic [3:0] fa; logic [1:0] fb; } el_t;
  el_t sa [2];
  always_comb begin
    {sa[1].fa[3:0], sa[0].fb[1:0]} = {wv, k};
  end
  assign o = sa[0].fa[0];
endmodule
