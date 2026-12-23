package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    extern task run();
  endclass
  task drv::run();
      int r;
      #10 pp.done(r);
  endtask
  class dummy;
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
