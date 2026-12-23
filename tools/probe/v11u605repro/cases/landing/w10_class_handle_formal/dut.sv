package p;
  int v;
  int w;
  class k; int n; endclass
  k cs;
  function void init(k cs);
    if (cs == null) cs = new;
    while (cs.n < 2) cs.n = cs.n + 1;
  endfunction
endpackage
module top;
  import p::*;
endmodule
