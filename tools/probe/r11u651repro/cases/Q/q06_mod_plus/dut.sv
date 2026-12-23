module top(output logic [31:0] o);
  typedef struct packed { integer unsigned a; integer unsigned b; } s_t;
  localparam s_t O = '{a: 56, b: 55};
  localparam s_t C = '{a: O.a + 1, b: 1};
  assign o = C.a;
endmodule
