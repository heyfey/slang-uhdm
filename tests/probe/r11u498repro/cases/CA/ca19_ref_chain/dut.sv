package p;
  typedef struct packed { logic [7:0] a; int unsigned n; } s_t;
  localparam s_t P = '{a: 8'd4, n: 17};
  localparam s_t Q = P;
endpackage
module top(output logic [31:0] o);
  assign o = p::Q.n;
endmodule
