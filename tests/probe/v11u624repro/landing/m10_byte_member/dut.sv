module top(input logic [1:0] i, output logic [9:0] o);
  typedef struct packed { byte n; logic [1:0] v; } q_t;
  localparam q_t QV = '{n: 8'd5, v: 2'b10};
  q_t arr [4];
  always_comb arr = '{default: QV};
  assign o = arr[i];
endmodule
