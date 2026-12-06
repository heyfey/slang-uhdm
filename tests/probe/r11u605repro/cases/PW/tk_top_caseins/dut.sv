package p;
  int v;
  task t(int v, int c);
    int x;
    int a[2];
    case (c) inside [v:2]: x = 1; endcase
  endtask
endpackage
module top;
  import p::*;
endmodule
