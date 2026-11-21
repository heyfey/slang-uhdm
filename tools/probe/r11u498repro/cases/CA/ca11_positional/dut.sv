// § patMemberReadTs498 — residue: still NOT_EQUAL on the law binary (README, Grid)
package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t P = '{8'h11, 8'h22};
endpackage
module top(output logic [7:0] o);
  assign o = p::P.b;
endmodule
