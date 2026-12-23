package pk; localparam int P = 1; localparam int W = 4; endpackage
module top(input logic [3:0] wv, input logic [1:0] k, output logic o);
  typedef struct packed { logic [3:0] fa; logic [1:0] fb; } el_t;
  el_t sa [2];
  always_comb begin
    sa[1].fa[pk::W-1:0] = wv;
  end
  assign o = sa[0].fa[0];
endmodule
