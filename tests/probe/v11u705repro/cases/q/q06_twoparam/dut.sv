package p;
parameter int N = 3;
  parameter int M = 1;
  typedef struct packed { logic a; logic b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef logic [1:0] v_t;
  function automatic logic [7:0] f(logic [7:0] x);
    s_t [N-1:M] loc;
    loc = x;
    return 8'(loc);
  endfunction
endpackage
module top (input logic [7:0] i, output logic [7:0] o);
  assign o = p::f(i);
endmodule
