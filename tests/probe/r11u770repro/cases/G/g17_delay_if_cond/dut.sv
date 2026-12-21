package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    task run();
      int r;
      #10 if (r > 0) pp.done(1);
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
