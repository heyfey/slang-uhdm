package pk;
  typedef struct packed { integer unsigned a; integer unsigned b; } s_t;
  localparam s_t D = '{a: 40, b: 30};
  localparam s_t O = '{a: 56, b: 55};
  localparam s_t C = '{a: (O.a == 3) ? D.a : O.a, b: 1};
endpackage
module top import pk::*; (output logic [31:0] o);
  assign o = C.a;
endmodule
