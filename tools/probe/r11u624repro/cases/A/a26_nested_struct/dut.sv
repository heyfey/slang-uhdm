module top(input logic [1:0] i, output logic [5:0] o);
  typedef struct packed { logic [1:0] x; logic [1:0] y; } in_t;
  typedef struct packed { logic [1:0] f; in_t e; } p_t;
  localparam p_t PDef = '{f: 2'b01, e: '{x: 2'b10, y: 2'b11}};
  p_t ap[4];
  always_comb ap = '{default: PDef};
  assign o = ap[i];
endmodule
