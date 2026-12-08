module top(input logic [1:0] i, output real o);
  typedef struct { real r; logic [1:0] v; } q_t;
  localparam q_t QV = '{r: 1.5, v: 2'b10};
  q_t arr [4];
  always_comb arr = '{default: QV};
  assign o = arr[i].r;
endmodule
