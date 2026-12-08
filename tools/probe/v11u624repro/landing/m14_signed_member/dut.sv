module top(input logic [1:0] i, output logic [7:0] o);
  typedef struct packed { logic signed [3:0] u; logic [3:0] v; } q_t;
  localparam q_t QV = '{u: 4'd3, v: 4'd12};
  q_t arr [4];
  always_comb arr = '{default: QV};
  assign o = arr[i];
endmodule
