package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    static port pp;
    static task run();
      int r;
      #10 pp.done(r);
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
