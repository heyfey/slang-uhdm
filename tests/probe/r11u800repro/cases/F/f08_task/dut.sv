module top;
  int x;
  task automatic t();
    fork : n
    join_none : n
    fork
    join_any
    x = 1;
  endtask
  initial t();
endmodule
