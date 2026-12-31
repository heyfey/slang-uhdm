module top;
  int q, w;
  task t();
    w = 0;
    fork
      disable t;
      randsequence(go) go : { q = 4; }; endsequence
    join
    w = 4;
  endtask
  initial t();
endmodule
