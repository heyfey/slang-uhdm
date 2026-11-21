package p;
  typedef struct packed { logic [7:0] a; logic [15:0] n; } s_t;
  localparam s_t P = '{a: 8'd4, n: 16'(300)};
endpackage
module top(output logic [15:0] o);
  assign o = p::P.n;
endmodule
