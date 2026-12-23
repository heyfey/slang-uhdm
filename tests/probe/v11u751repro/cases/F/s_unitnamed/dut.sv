package p;
  class e;
    int z;
  endclass
  class b;
    local b blks[int unsigned];
    extern function void get(ref b blks[$]);
  endclass
  function void b::get(ref b blks[$]);
    foreach (this.blks[k]) $display(k);
  endfunction
endpackage
import p::b;
module top; endmodule
