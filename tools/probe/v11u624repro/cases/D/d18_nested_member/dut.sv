module top(input logic [1:0] i, output logic [5:0] o);
  typedef struct packed { logic [1:0] f; logic [1:0] e; } p_t;
  typedef struct packed { p_t in; logic [1:0] g; } n_t;
  localparam n_t PD = '{in: '{f: 2'b01, e: 2'b10}, g: 2'b11};
  n_t a [4];
  always_comb a = '{default: PD};
  assign o = a[i];
endmodule
