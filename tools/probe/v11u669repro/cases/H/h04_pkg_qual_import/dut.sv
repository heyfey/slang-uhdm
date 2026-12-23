package p;
  typedef struct packed { logic [3:0] f; logic g; } s_t;
  localparam int N = 3;
  function automatic int dbl(int x); return 2 * x; endfunction
endpackage
package q;
  import p::*;
  localparam int M = dbl(N);
endpackage
module dut import p::*; (input s_t a, output logic [q::M-1:0] y);
  p::s_t r;
  assign r = a;
  assign y = {q::M{r.g}};
endmodule
