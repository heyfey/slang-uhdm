module top(output logic [15:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  function automatic logic [15:0] f(logic [15:0] v);
    a_t [1:0] t;
    t = v;
    return t;
  endfunction
  assign o = f(16'h1234);
endmodule
