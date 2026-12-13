package p;
  parameter int N = 2;
  typedef struct packed { logic a; logic b; } s_t;
  class c;
    function logic [3:0] f(logic [3:0] x);
      s_t [N-1:0] loc;
      loc = x;
      return loc;
    endfunction
  endclass
endpackage
module top (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
