typedef struct packed { logic y; bit x; } T;
module m;
  T v;
  task u;
    input T e;
    $display("%b", e);
  endtask
  task t(input T e);
    $display("%b", e);
  endtask
endmodule
