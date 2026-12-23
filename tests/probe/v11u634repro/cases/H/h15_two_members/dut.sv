module top(input logic [3:0] wv, input logic [1:0] k, output logic o);
  typedef struct packed { logic [3:0] fa; logic [1:0] fb; } el_t;
  typedef struct packed { el_t fc; logic fd; } ou_t;
  ou_t sa [2];
  always_comb begin
    sa[1].fc.fa[3:0] = wv;
  end
  assign o = sa[0].fd;
endmodule
