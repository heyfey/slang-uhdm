typedef struct packed { logic y; bit x; } T;
module m;
  T v;
  task automatic t;
    ref T e;
    e = '0;
  endtask
endmodule
