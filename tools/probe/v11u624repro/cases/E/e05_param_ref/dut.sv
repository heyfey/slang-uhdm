module top(input logic [1:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] f; logic [1:0] e; } p_t;
  localparam logic [1:0] K = 2'd1;
  localparam p_t PD = '{f: K, e: 2'b10};
  p_t a [4];
  always_comb a = '{default: PD};
  assign o = a[i];
endmodule
