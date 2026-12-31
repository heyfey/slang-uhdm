module top;
  int q, w;
  task t2(); w = 7; endtask
  initial fork
    t2();
    randsequence(go) go : { q = 4; }; endsequence
  join
endmodule
