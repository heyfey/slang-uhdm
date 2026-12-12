module top #(parameter int N = 2) (input logic [1:0] i, output logic [3:0] o);
  typedef struct packed {logic a; logic b;} s_t;
  function automatic logic [3:0] f(logic [1:0] x);
    s_t [N-1:0] acc;
    acc = {N{x}};
    return acc;
  endfunction
  assign o = f(i);
endmodule
