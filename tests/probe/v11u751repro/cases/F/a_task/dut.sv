package p;
  class e;
    int blks[string];
  endclass
  class b;
    local b blks[int unsigned];
    extern task get(ref e blks[$]);
  endclass
  task b::get(ref e blks[$]);
    foreach (this.blks[k]) $display(k);
  endtask
endpackage
module top; endmodule
