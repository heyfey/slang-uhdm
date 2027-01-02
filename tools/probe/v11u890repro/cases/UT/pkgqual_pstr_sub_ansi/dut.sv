package p;
typedef struct packed { logic [1:0] f; logic g; } w_t;
endpackage
module sub(input p::w_t x, output y);
  assign y = x;
endmodule
module top(input p::w_t a, output b);
  sub u(.x(a), .y(b));
endmodule
