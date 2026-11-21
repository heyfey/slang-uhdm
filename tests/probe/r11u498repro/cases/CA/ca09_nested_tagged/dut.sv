package p;
  typedef struct packed { int unsigned d; } in_t;
  typedef struct packed { in_t i; logic [3:0] e; } s_t;
endpackage
module kid #(parameter p::s_t C = '{i: '{d: 32}, e: 4'd1}) (output logic [31:0] o);
  assign o = C.i.d;
endmodule
module top(output logic [31:0] o); kid k(.o(o)); endmodule
