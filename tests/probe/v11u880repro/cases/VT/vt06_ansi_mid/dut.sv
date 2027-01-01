typedef struct packed { logic y; bit x; } T;
module m;
  T v;
  task a;
    input T e;
    $display("%b", e);
  endtask
  task b(input T e);
    $display("%b", e);
  endtask
  task c;
    input T e;
    $display("%b", e);
  endtask
endmodule
