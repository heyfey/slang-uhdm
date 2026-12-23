module inner(input logic [15:0] a, output logic [7:0] y);
  assign y = a[7:0];
endmodule
typedef struct packed { logic [7:0] lo; logic [7:0] hi; } s_t;
module top(input s_t r, output logic [7:0] y);
  inner u({r.hi, r.lo}, y);
endmodule
