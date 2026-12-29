module top;
  task t(input integer a);
    $display("t %0d", a);
  endtask
  initial top.t(1);
endmodule
