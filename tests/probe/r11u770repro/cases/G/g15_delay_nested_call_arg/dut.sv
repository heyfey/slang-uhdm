package p;
  class port;
    function int get(int x); return x; endfunction
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    task run();
      int r;
      #10 pp.done(pp.get(r));
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
