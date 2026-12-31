module top;
  int x, y;
  task t();
    y = 0;
    begin
      randsequence(main) main : { x = 1; }; endsequence
      y = 2;
    end
    y = 3;
  endtask
  initial t();
endmodule
