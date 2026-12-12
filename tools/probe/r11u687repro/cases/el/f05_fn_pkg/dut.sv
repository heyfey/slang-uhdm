package p;
  typedef struct packed {logic a; logic b;} e_t;
endpackage
module top(input logic [1:0] i, output logic [3:0] o);
  function automatic logic [3:0] f(logic [1:0] x);
    p::e_t [1:0] v;
    v = x;
    return v;
  endfunction
  assign o = f(i);
endmodule
