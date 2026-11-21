// v11u502 VI: a task whose single statement is a fork..join.
module top;
  int g;
  task t;
    input int x;
    int a = 1;
    fork
      g = a + x;
    join
  endtask
  initial t(2);
endmodule
