package p;
  int v;
  task t(int v, int c);
    int x;
    int a[2];
    if (c == 1) x = 0; else begin
      do x = 1; while (v == 1);
    end
  endtask
endpackage
module top;
  import p::*;
endmodule
