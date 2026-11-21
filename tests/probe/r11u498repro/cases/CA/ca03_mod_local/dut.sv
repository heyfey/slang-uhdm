package p;
  typedef struct packed { logic [7:0] a; int unsigned n; } s_t;
endpackage
module top(output logic [31:0] o);
  localparam p::s_t L = '{a: 8'd1, n: 7};
  assign o = L.n;
endmodule
