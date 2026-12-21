package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    task run();
      int r;
      wait (r > 0) pp.done(r);
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
