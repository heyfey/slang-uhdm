package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module top import p::*; (input logic [7:0] i, output logic [7:0] o);
  localparam s_t P = '{a: 8'h1, b: 8'h3};
  assign o = i ^ P.b;
endmodule
