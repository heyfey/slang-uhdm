module top(input logic [3:0] wv, input logic [1:0] k, output logic o);
  typedef struct packed { logic [3:0] fa; logic [1:0] fb; } el_t;
  el_t sa [2];
  task automatic tk(output logic [3:0] ov);
    ov = 4'h3;
  endtask
  always_comb tk(sa[1].fa[3:0]);
  assign o = sa[0].fa[0];
endmodule
