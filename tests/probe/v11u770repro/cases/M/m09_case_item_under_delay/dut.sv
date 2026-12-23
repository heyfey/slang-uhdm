package p;
  class port;
    function void done(int x);
    endfunction
  endclass
  class drv;
    port pp;
    task run();
      int r;
      #10 case (r)
        0: pp.done(r);
      endcase
    endtask
  endclass
endpackage
module top;
  p::drv d = new;
endmodule
