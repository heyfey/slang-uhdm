module top;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    task run();
      int r;
      #10 pp.done(r);
    endtask
  endclass
  drv d = new;
endmodule
