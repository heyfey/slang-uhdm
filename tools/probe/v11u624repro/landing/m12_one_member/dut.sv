module top(input logic [1:0] i, output logic [1:0] o);
  typedef struct packed { logic [1:0] u; } q_t;
  localparam q_t QV = '{u: 2'b01};
  q_t arr [4];
  always_comb arr = '{default: QV};
  assign o = arr[i];
endmodule
