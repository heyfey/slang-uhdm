package p;
  parameter int N = 2;
  typedef struct packed {logic a; logic b;} s_t;
  function automatic logic [3:0] f(logic [1:0] x);
    logic [3:0] r;
    begin : blk
      s_t [N-1:0] acc;
      acc = {x, x};
      r = acc;
    end
    return r;
  endfunction
endpackage
module top(input logic [1:0] i, output logic [3:0] o);
  assign o = p::f(i);
endmodule
