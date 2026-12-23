module top(input logic [1:0] i, output logic [65:0] o);
  typedef struct packed { logic [1:0] f; logic [63:0] w; } p_t;
  localparam p_t PD = '{f: 2'b01, w: 65'd5};
  p_t a [4];
  always_comb a = '{default: PD};
  assign o = a[i];
endmodule
