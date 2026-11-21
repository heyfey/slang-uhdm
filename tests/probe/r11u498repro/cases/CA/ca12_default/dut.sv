package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t P = '{a: 8'h11, default: 8'h33};
endpackage
module top(output logic [7:0] o);
  assign o = p::P.b;
endmodule
