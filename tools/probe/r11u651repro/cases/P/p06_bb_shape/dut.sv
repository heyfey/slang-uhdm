package pk;
  typedef struct packed { integer unsigned a; integer unsigned b; } s_t;
  localparam s_t D0 = '{a: 40, b: 30};
  localparam s_t D = D0;
  localparam s_t O = '{a: 56, default: "inv"};
  localparam s_t C = '{a: (O.a == "inv") ? D.a : O.a, b: (O.b == "inv") ? D.b : O.b};
endpackage
module top import pk::*; (output logic [31:0] o);
  assign o = C.a;
endmodule
