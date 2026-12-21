package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    task run(int a);
      int r;
      #10 pp.done(a);
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
