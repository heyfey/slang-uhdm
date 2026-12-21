package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class base;
    port pp;
    virtual task run();
    endtask
  endclass
  class drv extends base;
    virtual task run();
      int r;
      #10 pp.done(r);
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
