package p;
  typedef struct packed { logic [1:0] a; logic b; } in_t;
  typedef struct packed { in_t i; logic [1:0] c; } out_t;
  localparam out_t N = '{i: '{a: 2'b10, b: 1'b1}, c: 2'b01};
endpackage
module top(output logic [9:0] o);
  p::out_t v [2];
  always_comb v = '{default: p::N};
  assign o = {v[1], v[0]};
endmodule
