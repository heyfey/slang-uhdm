package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    task run();
      int r;
      forever begin
        #10 pp.done(r);
      end
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
