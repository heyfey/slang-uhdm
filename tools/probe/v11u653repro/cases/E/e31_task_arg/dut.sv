module top;
  task automatic tk(input enum logic [1:0] {TA0, TA1} [1:0] a);
    $display(a);
  endtask
endmodule
