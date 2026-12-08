module top(input logic [1:0] i, output logic [3:0] o);
  typedef struct packed { logic [3:0] u; logic [1:0] v; } q_t;
  localparam q_t QV = '{u: 4'b10x1, v: 2'b10};
  q_t arr [4];
  always_comb arr = '{default: QV};
  assign o = arr[i];
endmodule
