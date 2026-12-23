package pk;
  typedef struct packed { integer unsigned a; integer unsigned b; integer unsigned c; } s_t;
  localparam s_t O = '{a: 56, b: 55, default: "inv"};
endpackage
module top import pk::*; (output logic [31:0] o);
  assign o = O.a;
endmodule
