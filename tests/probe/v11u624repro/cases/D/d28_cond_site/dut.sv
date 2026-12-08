module top(input logic r, input logic [1:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] f; logic [1:0] e; } p_t;
  localparam p_t PD = '{f: 2'b01, e: 2'b10};
  p_t a [4];
  always_comb if (r) a = '{default: PD}; else a = '{default: '0};
  assign o = a[i];
endmodule
