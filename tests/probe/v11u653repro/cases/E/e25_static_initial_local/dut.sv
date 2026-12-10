module top;
  initial begin : ib
    static enum logic [1:0] {SL0, SL1} [1:0] sl = '0;
    $display(sl);
  end
endmodule
