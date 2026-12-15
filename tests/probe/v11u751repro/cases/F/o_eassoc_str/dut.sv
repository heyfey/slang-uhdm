package p;
  class a;
    int blks[string];
  endclass
  class b;
    local b blks[int unsigned];
    extern function void get(ref a blks[$]);
  endclass
  function void b::get(ref a blks[$]);
    foreach (this.blks[k]) $display(k);
  endfunction
endpackage
module top; endmodule
