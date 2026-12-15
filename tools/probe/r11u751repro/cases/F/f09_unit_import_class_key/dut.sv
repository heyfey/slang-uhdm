package p;
  class b;
    local int unsigned blks[b];
    extern function void get(ref b blks[$]);
  endclass
  function void b::get(ref b blks[$]);
    foreach (this.blks[k]) blks.push_back(k);
  endfunction
endpackage
import p::*;
module top; endmodule
