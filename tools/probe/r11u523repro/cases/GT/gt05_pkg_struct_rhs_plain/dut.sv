package p;
  typedef struct packed { logic [1:0] a; logic t; logic [1:0] b; } t;
  localparam t D = '{a: 2'b10, t: 1'b1, b: 2'b01};
endpackage
module top(output logic [4:0] o);
  p::t x;
  always_comb x = p::D;
  assign o = x;
endmodule
