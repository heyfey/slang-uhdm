// § patMemberReadTs498 — residue: still NOT_EQUAL on the law binary (README, Grid)
package p;
  typedef struct { logic [7:0] a; int unsigned n; } s_t;
  localparam s_t P = '{a: 8'd4, n: 19};
endpackage
module top(output logic [31:0] o);
  assign o = p::P.n;
endmodule
