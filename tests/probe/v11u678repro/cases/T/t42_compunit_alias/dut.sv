typedef struct packed { logic a; logic [2:0] b; } s_t;
typedef s_t a_t;
module top(input logic [3:0] i, output logic [3:0] o);
  a_t n;
  assign n = i;
  assign o = n;
endmodule
