typedef struct packed { logic y; bit x; } T;
module m;
  T v;
  task t;
    output T e;
    e = '0;
  endtask
endmodule
