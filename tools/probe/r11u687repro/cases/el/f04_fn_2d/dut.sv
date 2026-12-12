module top(input logic [1:0] i, output logic [7:0] o);
  typedef struct packed {logic a; logic b;} e_t;
  function automatic logic [7:0] f(logic [1:0] x);
    e_t [1:0][1:0] v;
    v = x;
    return v;
  endfunction
  assign o = f(i);
endmodule
