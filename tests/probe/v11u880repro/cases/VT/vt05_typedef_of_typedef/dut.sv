typedef struct packed { logic y; bit x; } T;
typedef T T2;
module m;
  T v;
  task t;
    input T2 e;
    $display("%b", e);
  endtask
endmodule
