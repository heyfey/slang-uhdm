module top(input logic [1:0] i, output logic [3:0] o);
  typedef enum logic [1:0] {RA, RB, RC} k_e;
  typedef struct packed { logic [1:0] u; k_e v; } q_t;
  localparam q_t QV = '{u: 2'b01, v: RC};
  q_t arr [4];
  always_comb arr = '{default: QV};
  assign o = arr[i];
endmodule
