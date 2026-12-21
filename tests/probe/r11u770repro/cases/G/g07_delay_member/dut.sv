package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    int m;
    task run();
      int r;
      #10 pp.done(m);
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
