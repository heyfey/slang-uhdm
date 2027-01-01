typedef struct packed { logic y; bit x; } T;
module m;
  T v;
  task t;
    inout T e;
    e = '0;
  endtask
endmodule
