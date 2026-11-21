package p;
  typedef struct packed { logic [7:0] a; logic [31:0] n; } s_t;
  localparam s_t P = '{a: 8'd4, n: "abcd"};
endpackage
module top(output logic [31:0] o);
  assign o = p::P.n;
endmodule
