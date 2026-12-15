package p;
  class e;
    int blks[string];
  endclass
  class b;
    local b blks[int unsigned];
    extern function void get(ref e blks[$]);
  endclass
  function void b::get(ref e blks[$]);
    foreach (this.blks[k]) $display(k);
  endfunction
endpackage
module top; endmodule
package q2; import p::*; endpackage
