package p;
  class b;
    local int unsigned blks[b];
    extern function void get(ref b q[$]);
  endclass
  function void b::get(ref b q[$]);
    foreach (this.blks[k]) q.push_back(k);
  endfunction
endpackage
import p::*;
module top; endmodule
