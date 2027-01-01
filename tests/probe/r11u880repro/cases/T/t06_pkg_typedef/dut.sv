package p;
  typedef struct packed { logic y; bit x; } T;
endpackage
module m;
  import p::*;
  T v;
  task t;
    input T e;
    $display("%b", e);
  endtask
endmodule
