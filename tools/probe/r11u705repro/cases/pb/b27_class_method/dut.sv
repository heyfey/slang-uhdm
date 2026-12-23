package p;
  parameter int N = 2;
  typedef struct packed {logic a; logic b;} s_t;
  class c;
    static function logic [3:0] f(logic [1:0] x);
      s_t [N-1:0] acc;
      acc = {x, x};
      return acc;
    endfunction
  endclass
endpackage
module top(input logic [1:0] i, output logic [3:0] o);
  assign o = p::c::f(i);
endmodule
