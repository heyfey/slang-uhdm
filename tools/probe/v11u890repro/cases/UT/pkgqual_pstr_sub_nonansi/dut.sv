package p;
typedef struct packed { logic [1:0] f; logic g; } w_t;
endpackage
module sub(x, y);
  input p::w_t x;
  output y;
  assign y = x;
endmodule
module top(input [3:0] a, output b);
  sub u(a, b);
endmodule
