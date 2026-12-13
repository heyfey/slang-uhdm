package p;
  parameter int N = 2;
  typedef struct packed {logic a; logic b;} s_t;
  function automatic logic [3:0] f(logic [1:0] x);
    s_t [N-1:0] acc;
    acc = {x, x};
    return acc;
  endfunction
endpackage
module top(input logic [1:0] i, output logic [11:0] o);
  for (genvar g = 0; g < 3; g++) begin : gl
    assign o[g*4 +: 4] = p::f(i);
  end
endmodule
