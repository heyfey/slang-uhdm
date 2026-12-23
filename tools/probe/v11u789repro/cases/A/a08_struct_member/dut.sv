// verifier 789 grid A (range query naming a dimension): a struct member operand
module m(output logic [7:0] o);
  typedef struct packed { logic [5:2] a; logic [3:0] b; } s_t;
  s_t s;
  wire [7:0] n = $high(s.a, 1);
  assign o = n;
endmodule
