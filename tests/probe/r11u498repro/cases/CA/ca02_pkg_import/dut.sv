package p;
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  localparam s_t P = '{a: 8'h5A, b: 4'd3};
endpackage
module top import p::*; (output logic [3:0] o);
  assign o = P.b;
endmodule
