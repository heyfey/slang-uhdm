typedef struct packed { logic y; bit x; } T;
module m;
  T v;
  task t;
    input T e, f;
    $display("%b", e, f);
  endtask
endmodule
