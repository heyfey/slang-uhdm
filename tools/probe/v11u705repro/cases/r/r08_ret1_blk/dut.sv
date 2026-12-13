package p;
  parameter int N = 2;
  typedef struct packed { logic a; logic b; } s_t;
  function automatic s_t [N-1:0] f(logic [3:0] x);
    for (int i = 0; i < 1; i++) begin
      s_t [N-1:0] blk;
      blk = x;
      f = blk;
    end
  endfunction
endpackage
module top (input logic [3:0] i, output logic [3:0] o);
  assign o = p::f(i);
endmodule
