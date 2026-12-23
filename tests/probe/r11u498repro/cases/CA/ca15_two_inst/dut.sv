package p;
  typedef struct packed { logic [7:0] a; int unsigned n; } s_t;
  localparam s_t B = '{a: 8'd2, n: 11};
endpackage
module kid #(parameter p::s_t C = '{a: 8'd1, n: 5}) (output logic [31:0] o);
  assign o = C.n;
endmodule
module top(output logic [31:0] o, output logic [31:0] q); kid #(.C(p::B)) k1(.o(o)); kid k2(.o(q)); endmodule
