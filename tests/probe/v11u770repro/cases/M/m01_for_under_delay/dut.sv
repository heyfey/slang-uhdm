package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    task run();
      int r;
      #10 for (int i = 0; i < r; i++) pp.done(r);
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
