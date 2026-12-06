package p;
  int v;
  task t(int v, int c);
    int x;
    int a[2];
    wait (v == 1) x = 1;
  endtask
endpackage
module top;
  import p::*;
endmodule
