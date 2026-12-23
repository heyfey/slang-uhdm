module top(input logic [1:0] i, output logic [5:0] o);
  typedef struct packed { logic [1:0] f; logic signed [3:0] s; } p_t;
  localparam p_t PD = '{f: 2'b01, s: 4'sb1110};
  p_t a [4];
  always_comb a = '{default: PD};
  assign o = a[i];
endmodule
