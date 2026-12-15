package p;
  class b;
    b blks[string];
    extern function void get(ref b blks[$]);
  endclass
  function void b::get(ref b blks[$]);
    foreach (this.blks[k]) blks.push_back(this.blks[k]);
  endfunction
endpackage
module top; endmodule
