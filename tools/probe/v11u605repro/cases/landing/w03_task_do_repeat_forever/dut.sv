package p;
  int v;
  int w;
  task t(input int v, output int o);
    o = 0;
    do begin o = o + 1; end while (v > o);
    repeat (v) o = o + 1;
    forever begin if (v == o) break; o = o + 1; end
  endtask
endpackage
module top;
  import p::*;
endmodule
