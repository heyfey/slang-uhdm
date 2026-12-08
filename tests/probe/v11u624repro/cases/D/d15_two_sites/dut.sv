module top(input logic [1:0] i, output logic [3:0] o, output logic [3:0] p);
  typedef struct packed { logic [1:0] f; logic [1:0] e; } p_t;
  localparam p_t PD = '{f: 2'b01, e: 2'b10};
  p_t a [4];
  p_t b [2];
  always_comb a = '{default: PD};
  always_comb b = '{default: PD};
  assign o = a[i];
  assign p = b[i[0]];
endmodule
