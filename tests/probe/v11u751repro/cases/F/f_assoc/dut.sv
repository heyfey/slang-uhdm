package p;
  class e;
    int blks[string];
  endclass
  class b;
    local b blks[int unsigned];
    extern function void get(ref e blks[string]);
  endclass
  function void b::get(ref e blks[string]);
    foreach (this.blks[k]) $display(k);
  endfunction
endpackage
module top; endmodule
