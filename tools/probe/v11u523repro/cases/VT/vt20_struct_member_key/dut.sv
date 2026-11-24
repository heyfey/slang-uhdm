package p;
  typedef struct packed { logic [1:0] a; logic b; } in_t;
  typedef struct packed { in_t x; in_t y; } out_t;
  localparam in_t I = '{a: 2'b01, b: 1'b1};
endpackage
module top(output logic [5:0] o, output logic [5:0] o2);
  p::out_t v, w;
  always_comb v = '{x: p::I, y: p::I};
  always_comb w = '{default: p::I};
  assign o = v;
  assign o2 = w;
endmodule
