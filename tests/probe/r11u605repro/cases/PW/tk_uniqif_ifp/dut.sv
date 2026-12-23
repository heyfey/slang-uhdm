package p;
  int v;
  task t(int v, int c);
    int x;
    int a[2];
    unique if (c == 1) begin
      if (v == 1) x = 1;
    end
  endtask
endpackage
module top;
  import p::*;
endmodule
