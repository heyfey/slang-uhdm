module top;
  task automatic tk();
    enum logic [1:0] {TM0, TM1} [1:0] tl;
    tl = '0;
  endtask
endmodule
