package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    int x;
    task run();
      int r;
      x <= #1 r;
      pp.done(r);
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
