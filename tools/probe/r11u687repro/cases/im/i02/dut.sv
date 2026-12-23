package p;
  typedef struct packed {logic a; logic b;} s_t;
  function automatic s_t f(s_t x);
    return x;
  endfunction
endpackage
module top import p::*; (input s_t i, output s_t o);
  assign o = f(i);
endmodule
