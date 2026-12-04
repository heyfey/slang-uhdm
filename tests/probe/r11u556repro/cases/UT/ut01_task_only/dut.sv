// a $unit task called from a module
task automatic show(input int v);
  $display(v);
endtask
module top;
  initial show(3);
endmodule
