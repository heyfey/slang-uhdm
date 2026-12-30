module top;
  task t(input int v);
    $my_t(v);
  endtask
  initial t(3);
endmodule
