package p;
  class b;
    local b blks[int unsigned];
    function void get(ref b blks[$]);
      foreach (this.blks[k]) blks.push_back(this.blks[k]);
    endfunction
  endclass
endpackage
module top; endmodule
