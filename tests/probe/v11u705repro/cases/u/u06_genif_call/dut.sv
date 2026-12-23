package p;
  parameter int N = 2;
  typedef struct packed { logic a; logic b; } s_t;
  function automatic logic [3:0] f(logic [3:0] x);
    s_t [N-1:0] loc;
    loc = x;
    return loc;
  endfunction
endpackage
module top #(parameter bit EN = 1) (input logic [3:0] i, output logic [3:0] o);
  if (EN) begin : g
    assign o = p::f(i);
  end else begin : h
    assign o = i;
  end
endmodule
