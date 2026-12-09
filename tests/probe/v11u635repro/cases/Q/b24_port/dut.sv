package p;
typedef logic [3:0] t;
typedef struct packed { p::t [3:0] m; } s_t;
endpackage
module sub(input p::s_t x, output logic [15:0] y);
  assign y = x;
endmodule
module top(input p::s_t i, output logic [15:0] o);
  sub u(.x(i), .y(o));
endmodule
