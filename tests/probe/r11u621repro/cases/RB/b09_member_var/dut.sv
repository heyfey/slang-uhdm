package p;
  typedef struct packed { int A; int B; } t;
  localparam t D = '{A: 15, B: 4};
endpackage
module top #(parameter p::t pt = p::D) ();
  logic [7:pt.B] v;
endmodule
