package p;
  parameter int N = 2;
  typedef struct packed {logic a; logic b;} s_t;
  function automatic logic [3:0] f(logic [1:0] x);
    s_t [N-1:0] acc;
    acc = {x, x};
    return acc;
  endfunction
endpackage
module m(input logic [1:0] i, output logic [3:0] o);
  assign o = p::f(i);
endmodule
module top #(parameter bit E = 1) (input logic [1:0] i, output logic [3:0] o);
  if (E) begin : g
    m u(.i(i), .o(o));
  end
endmodule
