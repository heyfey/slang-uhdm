// a static $unit task nobody calls, beside a module
task tick;
  #1;
endtask
module top;
  logic a;
  initial a = 1'b0;
endmodule
