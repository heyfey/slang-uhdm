module top(input logic [1:0] i, output logic [7:0] o);
  typedef struct packed { logic [1:0] f; logic [1:0] e; } p_t;
  typedef struct packed { p_t x; p_t y; } q_t;
  localparam p_t PD = '{f: 2'b01, e: 2'b10};
  q_t q;
  always_comb q = '{default: PD};
  assign o = q;
endmodule
