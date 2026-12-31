module top;
  int q, w;
  task t();
    begin
      randsequence(go) go : a b; a : { if (w == 1) break; q = 1; }; b : { if (w == 2) return; q = 2; }; endsequence
      w = 3;
    end
  endtask
  initial t();
endmodule
