typedef logic [3:0] T;
module m;
  T v;
  task t;
    input T e;
    $display("%b", e);
  endtask
endmodule
