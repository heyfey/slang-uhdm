package p;
  int x, y;
  task automatic t();
    y = 0;
    begin
      randsequence(main) main : { x = 1; }; endsequence
      y = 2;
    end
  endtask
endpackage
module top;
  initial p::t();
endmodule
