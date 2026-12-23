module top(input logic [1:0] i, output logic [1:0] o);
  typedef struct { realtime t; logic [1:0] v; } q_t;
  localparam q_t QV = '{t: 1ns, v: 2'b10};
  q_t arr [4];
  always_comb arr = '{default: QV};
  assign o = arr[i].v;
endmodule
