package p;
  class e;
    function int blks(); return 0; endfunction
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
