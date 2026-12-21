package p;
  int pv;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    task run();
      int r;
      #10 pp.done(pv);
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
