module top;
  task automatic tk();
    enum logic [1:0] {TM0, TM1} [1:0] tl = '0;
    $display(tl);
  endtask
endmodule
