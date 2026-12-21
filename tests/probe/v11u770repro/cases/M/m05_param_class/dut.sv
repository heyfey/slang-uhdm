package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv #(int N = 1);
    port pp;
    task run();
      int r;
      #10 pp.done(r);
    endtask
  endclass
endpackage
module top;
  p::drv #(2) d = new;
endmodule
