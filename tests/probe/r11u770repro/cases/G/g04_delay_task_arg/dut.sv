package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    function void go(int x); endfunction
    task run();
      int r;
      #10 go(r);
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
