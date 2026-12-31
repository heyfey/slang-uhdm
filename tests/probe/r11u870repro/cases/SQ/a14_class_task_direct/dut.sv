class C;
  int x, y;
  task t();
    y = 0;
    randsequence(main) main : { x = 1; }; endsequence
    y = 3;
  endtask
endclass
module top;
  C c;
  initial begin c = new; c.t(); end
endmodule
