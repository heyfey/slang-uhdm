module top;
  int q, w;
  task t();
    w = 0;
    begin : nb
      randsequence(go) go : { q = 4; }; endsequence
    end
    w = 1;
  endtask
  initial t();
endmodule
