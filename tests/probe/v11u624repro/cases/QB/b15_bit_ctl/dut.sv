module top(input logic [1:0] i, output logic [3:0] o);
  typedef struct packed { bit [1:0] u; bit [1:0] v; } q_t;
  localparam q_t QV = '{u: 2'b01, v: 2'b10};
  q_t arr [4];
  always_comb arr = '{default: QV};
  assign o = arr[i];
endmodule
