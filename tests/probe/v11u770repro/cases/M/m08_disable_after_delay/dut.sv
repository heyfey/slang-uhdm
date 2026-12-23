package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    task run();
      int r;
      fork : blk
        #10 pp.done(r);
      join_any
      disable blk;
      pp.done(r);
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
