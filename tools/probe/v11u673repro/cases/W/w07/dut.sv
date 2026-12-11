package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
endpackage
module top(output p::S [1:0] o);
  import p::*;
  function automatic S [1:0] f2(input S [1:0] y);
    return y;
  endfunction
  assign o = f2('0);
endmodule
