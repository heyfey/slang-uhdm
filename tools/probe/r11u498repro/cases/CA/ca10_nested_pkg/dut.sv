// § patMemberReadTs498 — residue: still NOT_EQUAL on the law binary (README, Grid)
package p;
  typedef struct packed { int unsigned d; } in_t;
  typedef struct packed { in_t i; logic [3:0] e; } s_t;
  localparam s_t P = '{i: '{d: 32}, e: 4'd1};
endpackage
module top(output logic [31:0] o);
  assign o = p::P.i.d;
endmodule
