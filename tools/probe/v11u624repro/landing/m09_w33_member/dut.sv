module top(input logic [1:0] i, output logic [34:0] o);
  typedef struct packed { logic [32:0] n; logic [1:0] v; } q_t;
  localparam q_t QV = '{n: 33'd5, v: 2'b10};
  q_t arr [4];
  always_comb arr = '{default: QV};
  assign o = arr[i];
endmodule
