package p;
  typedef struct packed { int unsigned d; logic h; } i_t;
  typedef struct packed { i_t i; int unsigned n; } s_t;
  localparam s_t B = '{i: '{d: 3, h: 1'b0}, n: 11};
endpackage
module kid #(parameter p::s_t C = p::B) (output logic [31:0] o);
  if (1) begin : g
    assign o = C.i.d;
  end
endmodule
module top(output logic [31:0] o); kid k(.o(o)); endmodule
