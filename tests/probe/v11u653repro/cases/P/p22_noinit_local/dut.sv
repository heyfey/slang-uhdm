module top;
  task automatic tk();
    enum logic [1:0] {KA, KB} [1:0] tl;
    $display(tl);
  endtask
endmodule
