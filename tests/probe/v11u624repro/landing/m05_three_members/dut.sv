module top(input logic [1:0] i, output logic [5:0] o);
  typedef struct packed { logic [1:0] u; logic [1:0] v; logic [1:0] w; } q_t;
  localparam q_t QV = '{u: 2'd1, v: 2'd2, w: 2'd3};
  q_t arr [4];
  always_comb arr = '{default: QV};
  assign o = arr[i];
endmodule
