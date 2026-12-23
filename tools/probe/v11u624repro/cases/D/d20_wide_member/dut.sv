module top(input logic [1:0] i, output logic [81:0] o);
  typedef struct packed { logic [1:0] f; logic [79:0] w; } p_t;
  localparam p_t PD = '{f: 2'b01, w: 80'hF0000000000000000001};
  p_t a [4];
  always_comb a = '{default: PD};
  assign o = a[i];
endmodule
