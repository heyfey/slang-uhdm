package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    event ev;
    task run();
      int r;
      @(ev) pp.done(r);
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
