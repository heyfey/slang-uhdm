package p;
  typedef struct packed { logic y; bit x; } T;
endpackage
import p::*;
module m;
  T v;
  task t;
    input T e;
    $display("%b", e);
  endtask
endmodule
