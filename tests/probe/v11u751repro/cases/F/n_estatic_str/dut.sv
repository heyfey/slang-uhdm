package p;
  class e;
    static int blks[string];
  endclass
  class b;
    local b blks[int unsigned];
    extern function void get(ref e q[$]);
  endclass
  function void b::get(ref e q[$]);
    foreach (this.blks[k]) $display(k);
  endfunction
endpackage
module top; endmodule
