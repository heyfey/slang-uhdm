// § patMemberReadTs498 — residue: still NOT_EQUAL on the law binary (README, Grid)
package p;
  typedef struct packed { logic [7:0] a; int unsigned n; } s_t;
endpackage
module kid #(parameter p::s_t C = '0) (output logic [31:0] o);
  assign o = C.n;
endmodule
module top(output logic [31:0] o); kid #(.C('{a: 8'd3, n: 13})) k(.o(o)); endmodule
