typedef union packed { logic [1:0] y; bit [1:0] x; } T;
module m;
  T v;
  task a;
    input T e;
    $display("%b", e);
  endtask
  task b(input T e);
    $display("%b", e);
  endtask
endmodule
