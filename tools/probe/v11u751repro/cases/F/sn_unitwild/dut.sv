package p;
  class e;
    int z;
  endclass
  class b;
    local b blks[int unsigned];
    extern function void get(ref b q[$]);
  endclass
  function void b::get(ref b q[$]);
    foreach (this.blks[k]) $display(k);
  endfunction
endpackage
import p::*;
module top; endmodule
