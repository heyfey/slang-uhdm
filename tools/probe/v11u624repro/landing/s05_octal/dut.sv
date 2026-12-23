module top(input logic [1:0] i, output logic [5:0] o);
  typedef struct packed { logic [2:0] u; logic [2:0] v; } q_t;
  localparam q_t QV = '{u: 3'o5, v: 3'o2};
  q_t arr [4];
  always_comb arr = '{default: QV};
  assign o = arr[i];
endmodule
