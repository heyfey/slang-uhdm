typedef struct packed { logic y; bit x; } T;
interface I;
  T v;
  task t;
    input T e;
    $display("%b", e);
  endtask
endinterface
module m;
  I i();
endmodule
