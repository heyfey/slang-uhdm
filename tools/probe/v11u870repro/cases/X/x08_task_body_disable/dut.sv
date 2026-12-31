module top;
  int q, w;
  task t();
    begin : tb
      fork
        disable tb;
      join
      w = 1;
    end
    randsequence(go) go : { q = 4; }; endsequence
  endtask
  initial t();
endmodule
