typedef struct packed { logic y; bit x; } T;
task t;
  input T e;
  $display("%b", e);
endtask
module m;
  T v;
  initial t(v);
endmodule
