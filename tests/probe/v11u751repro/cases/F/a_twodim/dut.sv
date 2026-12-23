package p;
  class e;
    int blks[string][int];
  endclass
  class b;
    local b blks[int unsigned][string];
    extern function void get(ref e blks[$]);
  endclass
  function void b::get(ref e blks[$]);
    foreach (this.blks[k, j]) $display(k);
  endfunction
endpackage
module top; endmodule
