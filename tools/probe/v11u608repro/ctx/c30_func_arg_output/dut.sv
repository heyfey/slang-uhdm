module top(output logic [15:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  logic [15:0] r;
  function automatic void f(output a_t [1:0] v); v = 16'h1234; endfunction
  always_comb f(r);
  assign o = r;
endmodule
