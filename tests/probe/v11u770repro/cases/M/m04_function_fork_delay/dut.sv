package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    function void run();
      int r;
      fork
        #10 pp.done(r);
      join_none
    endfunction
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
