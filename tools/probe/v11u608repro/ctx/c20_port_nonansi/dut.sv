package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
endpackage
module sub(i, o);
  input p::a_t [1:0] i;
  output logic [15:0] o;
  assign o = i;
endmodule
module top(input logic [15:0] i, output logic [15:0] o);
  sub u(.i(i), .o(o));
endmodule
