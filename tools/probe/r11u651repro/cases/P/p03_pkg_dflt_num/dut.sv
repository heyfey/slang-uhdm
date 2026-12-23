package pk;
  typedef struct packed { integer unsigned a; integer unsigned b; integer unsigned c; } s_t;
  localparam s_t O = '{a: 56, b: 55, default: 7};
  localparam s_t C = '{a: O.a, b: O.b, c: (O.c == 7) ? 3 : O.c};
endpackage
module top import pk::*; (output logic [31:0] o);
  assign o = C.c;
endmodule
