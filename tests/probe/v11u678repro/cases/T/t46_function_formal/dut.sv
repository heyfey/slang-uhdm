module top(input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic a; logic [2:0] b; } s_t;
  typedef s_t a_t;
  function automatic logic [3:0] f(a_t x);
    return x;
  endfunction
  a_t n;
  assign n = i;
  assign o = f(n);
endmodule
