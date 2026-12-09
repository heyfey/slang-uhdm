module top(input logic [3:0] wv, input logic [1:0] k, output logic o);
  typedef struct packed { logic [3:0] fa; logic [1:0] fb; } el_t;
  typedef struct packed { el_t [1:0] fc; } ou_t;
  ou_t sb;
  el_t sa [2];
  always_comb begin
    sb.fc[1].fa[3:0] = wv;
  end
  assign o = sa[0].fa[0];
endmodule
