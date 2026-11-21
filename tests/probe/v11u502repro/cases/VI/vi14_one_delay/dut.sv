// v11u502 VI: a task whose single statement is a delayed assignment.
module top;
  int g;
  task t;
    input int x;
    int a = x * 2;
    #1 g = a;
  endtask
  initial t(2);
endmodule
