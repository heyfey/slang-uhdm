package p;
  class e;
    int z;
  endclass
  class b;
    local b blks[$];
    extern function void get(ref b q[$]);
  endclass
  function void b::get(ref b q[$]);
    foreach (this.blks[k]) $display(k);
  endfunction
endpackage
module top; endmodule
