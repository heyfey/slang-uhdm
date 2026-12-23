typedef struct packed {logic a; logic b;} s_t;
module top(input logic [1:0] i, output logic [3:0] o);
  parameter int N = 2;
  function automatic s_t [N-1:0] f(logic [1:0] x);
    return {x, x};
  endfunction
  assign o = f(i);
endmodule
