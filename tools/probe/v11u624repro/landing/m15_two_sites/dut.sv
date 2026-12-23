module top(input logic [1:0] i, output logic [3:0] o, output logic [3:0] o2);
  typedef struct packed { logic [1:0] u; logic [1:0] v; } q_t;
  localparam q_t QV = '{u: 2'b01, v: 2'b10};
  q_t arr [4];
  q_t brr [2];
  always_comb arr = '{default: QV};
  always_comb brr = '{default: QV};
  assign o = arr[i];
  assign o2 = brr[i[0]];
endmodule
