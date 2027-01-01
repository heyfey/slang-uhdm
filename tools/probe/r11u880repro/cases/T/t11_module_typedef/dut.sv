module m;
  typedef struct packed { logic y; bit x; } T;
  T v;
  task t;
    input T e;
    $display("%b", e);
  endtask
endmodule
