class K;
  int q, w;
  task t();
    w = 0;
    fork
      w = 1;
      randsequence(go) go : { q = 4; }; endsequence
    join
    w = 3;
  endtask
endclass
module top;
  K k;
  initial begin k = new; k.t(); end
endmodule
