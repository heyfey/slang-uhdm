module top(input logic [1:0] i, output logic [1:0] o);
  typedef struct packed { logic u; logic v; } q_t;
  localparam q_t QV = '{u: 1'bx, v: 1'b0};
  q_t arr [4];
  always_comb arr = '{default: QV};
  assign o = arr[i];
endmodule
