module top(output logic [3:0] o);
  typedef struct packed { logic [1:0] f; logic [1:0] e; } p_t;
  typedef struct packed { p_t a; p_t b; } w_t;
  localparam p_t PDef = '{f: 2'b01, e: 2'b10};
  w_t s;
  always_comb s = '{default: PDef};
  assign o = s.a;
endmodule
