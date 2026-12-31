class C;
  int x, y;
  task t();
    y = 0;
    begin
      randsequence(main) main : { x = 1; }; endsequence
      if (x == 1) y = 2;
    end
    y = 3;
  endtask
endclass
module top;
  C c;
  initial begin c = new; c.t(); end
endmodule
