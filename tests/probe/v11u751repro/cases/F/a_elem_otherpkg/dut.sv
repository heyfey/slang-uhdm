package pe;
  class e;
    int blks[string];
  endclass
endpackage
package p;
  import pe::*;
  class b;
    local b blks[int unsigned];
    extern function void get(ref e blks[$]);
  endclass
  function void b::get(ref e blks[$]);
    foreach (this.blks[k]) $display(k);
  endfunction
endpackage
module top; endmodule
