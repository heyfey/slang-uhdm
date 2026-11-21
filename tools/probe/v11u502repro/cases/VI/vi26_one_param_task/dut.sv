// v11u502 VI: a task with a body port, a parameter, an initialised local and two statements.
module top;
  int g;
  task t;
    input int x;
    parameter P = 2;
    int a = x;
    g = a;
    g = g + P;
  endtask
  initial t(1);
endmodule
