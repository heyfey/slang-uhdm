// v11u502 VI: a task with a body port whose single statement is a blocking assignment.
module top;
  int g;
  task t;
    input int x;
    int a = x + 1;
    g = a;
  endtask
  initial t(2);
endmodule
