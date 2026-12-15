package p;
  class e0; int blks[string]; endclass
  class e2 extends e0; endclass
  class e;
    int z;
  endclass
  class b;
    local b blks[int unsigned];
    extern function void get(ref e2 blks[$]);
  endclass
  function void b::get(ref e2 blks[$]);
    foreach (this.blks[k]) $display(k);
  endfunction
endpackage
module top; endmodule
