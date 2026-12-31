module top;
  int q, w;
  task t();
    begin
      randsequence(go) go : { q = 4; }; endsequence
    end
  endtask
  initial t();
endmodule
