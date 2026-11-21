package p;
  typedef struct packed { logic [7:0] a; logic [7:0] n; } s_t;
  localparam s_t P = '{a: 8'd4, n: {4'h1, 4'h2}};
endpackage
module top import p::*; (output logic [7:0] o);
  assign o = P.n;
endmodule
