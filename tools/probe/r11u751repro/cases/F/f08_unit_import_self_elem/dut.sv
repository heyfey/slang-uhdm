package p;
  class b;
    local b blks[int unsigned];
    extern function void get(ref b blks[$]);
  endclass
  function void b::get(ref b blks[$]);
    foreach (this.blks[k]) blks.push_back(this.blks[k]);
  endfunction
endpackage
import p::*;
module top; endmodule
