package p;
  typedef struct packed { logic [7:0] a; int unsigned n; } s_t;
  localparam s_t B = '{a: 8'd2, n: 11};
endpackage
module kid #(parameter p::s_t C = '0) (output logic [7:0] o);
  assign o = C.a;
endmodule
module top(output logic [7:0] o); kid #(.C(p::B)) k(.o(o)); endmodule
