typedef enum logic [1:0] { A0, A1 } T;
module m;
  T v;
  task t;
    input T e;
    $display("%b", e);
  endtask
endmodule
