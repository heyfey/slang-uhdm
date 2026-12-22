// verifier 789 grid A (range query naming a dimension): an unpacked array of a packed struct, dimension 2
module m(output logic [7:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  s_t d [5];
  wire [7:0] n = $high(d, 2);
  assign o = n;
endmodule
