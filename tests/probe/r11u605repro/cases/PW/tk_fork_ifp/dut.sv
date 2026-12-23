package p;
  int v;
  task t(int v, int c);
    int x;
    int a[2];
    fork
      begin
      if (v == 1) x = 1;
      end
    join
  endtask
endpackage
module top;
  import p::*;
endmodule
