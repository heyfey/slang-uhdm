package p;
  class port;
    function void done(int x);
    endfunction
    task put(int x);
    endtask
  endclass
  class drv;
    port pp;
    int cnt;
    event ev;
    task run(int f);
      int r;
      #5 pp.done(r);
      #(r) pp.done(f);
      wait (cnt > 0) pp.done(r);
      @(ev) pp.done(r);
      #1 if (r > 0) pp.done(cnt);
      #1 begin
        int q;
        pp.done(q);
        pp.done(r);
      end
      repeat (2) #1 pp.put(r);
      #1 while (r < 2) r = r + 1;
      #1 case (r)
        0: pp.done(f);
        default: pp.done(r);
      endcase
      fork
        #2 pp.done(r);
        pp.done(f);
      join
      pp.done(r);
    endtask
    function void now(int g);
      int h;
      pp.done(h);
      if (g > 0) pp.done(g);
    endfunction
  endclass
endpackage
module top;
  p::drv d = new;
  initial d.run(1);
endmodule
