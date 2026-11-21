package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t P = '{a: 8'h11, b: 8'h22};
endpackage
module top import p::*; (output logic [7:0] o, output logic [7:0] q);
  assign o = P.a;
  assign q = P.a;
endmodule
