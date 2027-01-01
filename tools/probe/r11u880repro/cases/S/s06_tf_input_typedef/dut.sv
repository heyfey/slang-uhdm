typedef struct packed { logic y; bit x; } T;
module m;
  T v;
  task t;
    input T e;
    $display("%b", e);
  endtask
endmodule
