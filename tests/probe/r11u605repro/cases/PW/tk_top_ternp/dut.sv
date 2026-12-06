package p;
  int v;
  task t(int v, int c);
    int x;
    int a[2];
    x = (v == 1) ? 1 : 0;
  endtask
endpackage
module top;
  import p::*;
endmodule
