package p;
  class b;
    local b blks[int unsigned];
    extern function void get(ref b q[$]);
  endclass
  function void b::get(ref b q[$]);
    foreach (this.blks[k]) q.push_back(this.blks[k]);
  endfunction
endpackage
module top; endmodule
