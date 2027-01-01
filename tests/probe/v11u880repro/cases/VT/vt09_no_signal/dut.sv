typedef struct packed { logic y; bit x; } T;
module m;
  task t;
    input T e;
    $display("%b", e);
  endtask
endmodule
