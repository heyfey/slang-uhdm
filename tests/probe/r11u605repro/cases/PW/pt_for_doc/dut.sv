package p;
  int v;
  task t(int v, int c);
    int x;
    int a[2];
    for (int i = 0; i < c; i++) begin
      do x = 1; while (v == 1);
    end
  endtask
endpackage
module top;
  import p::*;
endmodule
