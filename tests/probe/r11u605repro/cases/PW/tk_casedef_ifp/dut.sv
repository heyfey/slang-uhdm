package p;
  int v;
  task t(int v, int c);
    int x;
    int a[2];
    case (c)
      1: x = 0;
      default: begin
      if (v == 1) x = 1;
    end
    endcase
  endtask
endpackage
module top;
  import p::*;
endmodule
