module top(input logic [1:0] i, output logic [69:0] o);
  typedef struct packed { logic [1:0] f; logic [33:0] g; logic [33:0] h; } p_t;
  localparam p_t PD = '{f: 2'b01, g: 34'd1, h: 34'd2};
  p_t a [4];
  always_comb a = '{default: PD};
  assign o = a[i];
endmodule
