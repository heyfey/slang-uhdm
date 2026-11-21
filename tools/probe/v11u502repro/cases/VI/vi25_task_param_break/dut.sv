// v11u502 VI: a task with a body port, an initialised local before a parameter and one after it.
module top;
  int g;
  task t;
    input int x;
    int pre = 1;
    parameter P = 2;
    int post = 3;
    g = x + pre + post + P;
  endtask
  initial t(1);
endmodule
