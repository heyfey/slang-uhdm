package p;
typedef logic [3:0] t;
function automatic logic [4:0] f(input logic [4:0] x);
  typedef struct packed { t a; logic b; } s_t;
  s_t s;
  s = x;
  return s;
endfunction
endpackage
module top(output logic [4:0] o);
  assign o = p::f(5'h3);
endmodule
