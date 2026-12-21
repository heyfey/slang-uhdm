package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    task run();
      int r;
      #10 begin : nb int z; pp.done(z); end
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
