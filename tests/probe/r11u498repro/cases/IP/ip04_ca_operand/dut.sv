// § patMemberReadInPlaceTs498 — residue: still NOT_EQUAL on the law binary (README, Grid)
package p;
  typedef struct packed { logic [7:0] x; logic [7:0] y; } s_t;
endpackage
module top #(parameter p::s_t PS = '{x: 8'd1, y: 8'd2}) (output logic [7:0] o);
  assign o = (PS.x == 8'd1) ? 8'd3 : 8'd4;
endmodule
